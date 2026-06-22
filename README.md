# Avito Skill + MCP Setup

Готовый набор для работы с Avito через связку:

- `elchin92/avito-mcp` для доступа к своему аккаунту Avito по официальному API;
- `Ascard/mcp-avito` для исследования рынка, конкурентов и формулировок на публичных страницах Avito.

В репозитории лежит:

- `avito/` — исходники skill;
- `avito/SKILL.md` — основная инструкция skill;
- `avito/references/mcp-setup.md` — инструкция по подключению обоих MCP;
- `avito/scripts/write-claude-avito-config.ps1` — PowerShell-скрипт генерации `claude_desktop_config.json`;
- `avito.skill` — упакованный skill-файл;
- `avito.zip` — zip-архив skill.

## Для чего это

Этот набор нужен, чтобы:

- анализировать свои объявления Avito;
- искать более сильные ключевые слова и рыночные паттерны;
- сравнивать конкурентов;
- переписывать заголовки и описания;
- безопасно готовить изменения в live-аккаунте через MCP.

## Быстрый старт

1. Возьми `Client_id`, `Client_secret` и `Profile_id` в Avito Developer Portal.
2. Установи и подключи `avito-mcp`.
3. Собери локально `Ascard/mcp-avito`.
4. Открой `avito/references/mcp-setup.md`.
5. При необходимости сгенерируй конфиг через:

```powershell
powershell -ExecutionPolicy Bypass -File .\avito\scripts\write-claude-avito-config.ps1 `
  -ClientId "YOUR_CLIENT_ID" `
  -ClientSecret "YOUR_CLIENT_SECRET" `
  -ProfileId "YOUR_PROFILE_ID" `
  -ChromeExecutablePath "C:\Program Files\Google\Chrome\Application\chrome.exe"
```

## Важно

В репозитории нет живых ключей, токенов и паролей. Все чувствительные значения нужно подставлять локально у себя.
