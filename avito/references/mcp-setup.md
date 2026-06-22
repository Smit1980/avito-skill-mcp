# Avito MCP Setup

Use this reference when the user wants to install, connect, verify, or troubleshoot the two MCP servers used by the `avito` skill.

## Capability Split

- `elchin92/avito-mcp`
  - Official Avito API.
  - Works with the user's own account.
  - Good for listings, stats, balance, chats, reviews, orders, and controlled write actions.
  - Free to connect, but Avito promotion actions themselves may spend money.

- `Ascard/mcp-avito`
  - Browser scraper over public Avito pages.
  - Good for search-result analysis, competitor wording, price comparison, and keyword discovery by observing the market.
  - Does not log into the user's Avito account or automate private cabinet actions.

## Recommended Combined Windows Config

Use this pattern in `%APPDATA%\\Claude\\claude_desktop_config.json`:

```json
{
  "mcpServers": {
    "avito": {
      "command": "npx",
      "args": ["-y", "avito-mcp"],
      "env": {
        "Client_id": "YOUR_CLIENT_ID",
        "Client_secret": "YOUR_CLIENT_SECRET",
        "Profile_id": "YOUR_PROFILE_ID",
        "AVITO_MCP_MODE": "guarded",
        "AVITO_MCP_DRY_RUN_DEFAULT": "true"
      }
    },
    "avito-scraper": {
      "command": "node",
      "args": ["C:\\Temp\\mcp-avito\\dist\\mcp\\server.js"],
      "env": {
        "CHROME_EXECUTABLE_PATH": "C:\\Temp\\mcp-avito\\chrome-win64\\chrome.exe"
      }
    }
  }
}
```

Why this default:

- `guarded` exposes reads and safer writes, while hiding the most dangerous money and public operations.
- `AVITO_MCP_DRY_RUN_DEFAULT=true` forces preview behavior first for destructive actions.

## Fastest Local Start

Use the helper script in this skill to generate a ready config:

```powershell
powershell -ExecutionPolicy Bypass -File .\avito\scripts\write-claude-avito-config.ps1 `
  -ClientId "YOUR_CLIENT_ID" `
  -ClientSecret "YOUR_CLIENT_SECRET" `
  -ProfileId "YOUR_PROFILE_ID" `
  -ChromeExecutablePath "C:\Program Files\Google\Chrome\Application\chrome.exe"
```

This writes a preview config to:

- `%TEMP%\claude_desktop_config.avito.generated.json`

To write directly into Claude Desktop config, run the same command with `-WriteConfig`.

## Installing `elchin92/avito-mcp`

Minimal local setup:

1. Get `Client_id`, `Client_secret`, and `Profile_id` from Avito Developer Portal.
2. Add the `avito` server with `command: npx` and `args: ["-y", "avito-mcp"]`.
3. Restart the MCP client.

Useful defaults:

- `AVITO_MCP_MODE=read_only` for pure analysis.
- `AVITO_MCP_MODE=guarded` for analysis plus cautious edits.
- `AVITO_MCP_CONFIRMATION_MODE=money_public` is the default confirmation gate.

## Installing `Ascard/mcp-avito`

This MCP is not zero-install. It needs a local clone and build:

```powershell
git clone https://github.com/Ascard/mcp-avito.git C:\Temp\mcp-avito
cd C:\Temp\mcp-avito
pnpm install
pnpm build
```

After build, point the MCP config to:

- `C:\Temp\mcp-avito\dist\mcp\server.js`
- the local Chrome executable via `CHROME_EXECUTABLE_PATH`

## Quick Verification

Check `avito-mcp` first:

- ask for balance;
- ask for one known listing from the account;
- ask for `meta_health` or `meta_auth_status` if diagnosis is needed.

Check `mcp-avito` next:

- search a common product query;
- open one result's details.

## Troubleshooting Notes

If `avito-mcp` fails:

- verify `Client_id`, `Client_secret`, and `Profile_id`;
- use `meta_auth_status`;
- reduce scope to `read_only` until the connection is stable.

If `mcp-avito` fails:

- verify that `dist\\mcp\\server.js` exists;
- verify `CHROME_EXECUTABLE_PATH`;
- expect captcha or IP throttling on heavy scraping;
- keep result counts moderate.

## Important Limit

These two MCPs do not provide browser login automation inside the user's private Avito cabinet.

If the user is ready to type a login and password in a browser, that can help only in a separate custom browser-automation workflow. It does not change how these two MCP servers work:

- `avito-mcp` needs Avito API credentials from the developer portal, not site login and password;
- `mcp-avito` is for public page scraping and may require manual captcha handling, but not account login for cabinet actions.

Use:

- API MCP for private account operations;
- browser MCP for public-market research.
