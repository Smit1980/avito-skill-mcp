param(
  [Parameter(Mandatory = $true)]
  [string]$ClientId,

  [Parameter(Mandatory = $true)]
  [string]$ClientSecret,

  [Parameter(Mandatory = $true)]
  [string]$ProfileId,

  [string]$AvitoScraperRoot = "C:\Temp\mcp-avito",
  [string]$ChromeExecutablePath = "",
  [switch]$InstallScraper,
  [switch]$WriteConfig
)

$ErrorActionPreference = "Stop"

function Require-Command {
  param([string]$Name)
  if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
    throw "Required command not found: $Name"
  }
}

function Resolve-ChromePath {
  param([string]$ExplicitPath)

  if ($ExplicitPath -and (Test-Path -LiteralPath $ExplicitPath)) {
    return $ExplicitPath
  }

  $candidates = @(
    "C:\Program Files\Google\Chrome\Application\chrome.exe",
    "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe",
    "C:\Program Files\Chromium\Application\chrome.exe",
    "C:\Program Files (x86)\Chromium\Application\chrome.exe"
  )

  foreach ($candidate in $candidates) {
    if (Test-Path -LiteralPath $candidate) {
      return $candidate
    }
  }

  throw "Chrome executable not found. Pass -ChromeExecutablePath explicitly."
}

function Ensure-Scraper {
  param(
    [string]$Root,
    [switch]$DoInstall
  )

  if (-not $DoInstall) {
    return
  }

  Require-Command "git"
  Require-Command "pnpm"

  if (-not (Test-Path -LiteralPath $Root)) {
    git clone https://github.com/Ascard/mcp-avito.git $Root
  }

  Push-Location $Root
  try {
    pnpm install
    pnpm build
  }
  finally {
    Pop-Location
  }
}

function Build-ConfigObject {
  param(
    [string]$ApiClientId,
    [string]$ApiClientSecret,
    [string]$ApiProfileId,
    [string]$ScraperRoot,
    [string]$ChromePath
  )

  return [ordered]@{
    mcpServers = [ordered]@{
      avito = [ordered]@{
        command = "npx"
        args = @("-y", "avito-mcp")
        env = [ordered]@{
          Client_id = $ApiClientId
          Client_secret = $ApiClientSecret
          Profile_id = $ApiProfileId
          AVITO_MCP_MODE = "guarded"
          AVITO_MCP_DRY_RUN_DEFAULT = "true"
        }
      }
      "avito-scraper" = [ordered]@{
        command = "node"
        args = @((Join-Path $ScraperRoot "dist\mcp\server.js"))
        env = [ordered]@{
          CHROME_EXECUTABLE_PATH = $ChromePath
        }
      }
    }
  }
}

Ensure-Scraper -Root $AvitoScraperRoot -DoInstall:$InstallScraper

$resolvedChrome = Resolve-ChromePath -ExplicitPath $ChromeExecutablePath
$configObject = Build-ConfigObject `
  -ApiClientId $ClientId `
  -ApiClientSecret $ClientSecret `
  -ApiProfileId $ProfileId `
  -ScraperRoot $AvitoScraperRoot `
  -ChromePath $resolvedChrome

$targetDir = Join-Path $env:APPDATA "Claude"
$targetPath = Join-Path $targetDir "claude_desktop_config.json"
$previewPath = Join-Path $env:TEMP "claude_desktop_config.avito.generated.json"

if (-not (Test-Path -LiteralPath $targetDir)) {
  New-Item -ItemType Directory -Path $targetDir | Out-Null
}

$json = $configObject | ConvertTo-Json -Depth 8
$json | Set-Content -LiteralPath $previewPath -Encoding UTF8

if ($WriteConfig) {
  $json | Set-Content -LiteralPath $targetPath -Encoding UTF8
  Write-Host "Claude Desktop config written to: $targetPath"
}
else {
  Write-Host "Config preview written to: $previewPath"
  Write-Host "Run again with -WriteConfig to write into Claude Desktop config."
}

Write-Host "Resolved Chrome path: $resolvedChrome"
Write-Host "Scraper root: $AvitoScraperRoot"
