# Веха · Подключение к 24 ИИ-помощникам

В таблицах собраны ссылки на плагины, примеры конфигураций и инструкции. Наличие инструкции не подтверждает приём в магазин или работу в конкретной учётной записи.

Выберите помощника и проверьте, кто получит данные. В Вехе откройте «Аккаунт → AI-помощники». Используйте доступ только для указанного получателя. Если такой получатель отсутствует, остановитесь до его подключения. Не передавайте ключ одного сервиса другому. Не публикуйте ключи в чате, общем проекте или репозитории.

## Пакеты и настройки

| Помощник | Как подключить |
|---|---|
| Claude Code | [Плагин Claude Code](claude-code/README.md) |
| Pi | [Настройка MCP](additional/pi/README.md) |
| Hermes Agent | [Локальный адаптер для Windows](additional/hermes/README.md) |
| Codex | [Штатное подключение](README.md) или [локальный адаптер для Windows](additional/codex/README.md) |
| Grok Build | [Настройки HTTP](additional/grok-build/README.md) |
| OpenCode | [Настройки сервера](additional/opencode/README.md) |
| DeepSeek Harness | [Пакет Harness](deepseek-harness/README.md) |
| Claude Duet | [Через подключения Claude](additional/claude-duet/README.md) |
| Capy | [Личное подключение](additional/capy/README.md) |
| Orca | [Личное подключение](additional/orca/README.md) |
| Antigravity | [Установщик](antigravity/README.md) и [ручная настройка](agent-setup/manual-cards.md#antigravity) |
| T3 Code | [Настройки T3](agent-setup/manual-cards.md#t3-code) |
| Devin | [Локальные настройки CLI](agent-setup/manual-cards.md#devin) |
| OpenClaw | [Настройки шлюза](agent-setup/manual-cards.md#openclaw) |
| GitHub Copilot | [VS Code и облачный агент](agent-setup/manual-cards.md#github-copilot) |
| Kiro | [IDE и CLI](agent-setup/manual-cards.md#kiro) |

## Подключение в интерфейсе платформы

| Помощник | Где проверить доступ |
|---|---|
| ChatGPT Dots | [Существующее приложение в ChatGPT](agent-setup/manual-cards.md#chatgpt-dots) |
| Grok Bot | [Пользовательский коннектор](agent-setup/manual-cards.md#grok-bot) |
| Muse | [Экспериментальный сценарий проверки API](agent-setup/manual-cards.md#muse) |
| Manus | [Настройки коннекторов](agent-setup/manual-cards.md#manus) |
| Lovable | [Настройки пространства](agent-setup/manual-cards.md#lovable) |
| Replit Agent | [Настройки MCP](agent-setup/manual-cards.md#replit-agent) |
| Microsoft Copilot | [Copilot Studio](agent-setup/manual-cards.md#microsoft-copilot) |
| Perplexity Computer | [Настройки подключения](agent-setup/manual-cards.md#perplexity-computer) |

## Проверка без чтения поездок

Для удалённого MCP используется `https://vekha.synapsea.agency/api/v1/ai/mcp`. После входа обновите список инструментов. Если доступен `describe_plan_commands`, запросите только описание `trip.setDates`. Успешный ответ содержит поля команды. Это не разрешает чтение, запись или отправку данных поездки. Если инструмента нет, проверьте версию и права. Не расширяйте их автоматически.

Для адаптеров Windows сохраните структуру каталогов. Из корня пакета запустите в PowerShell `.\marketplace\Vekha-LocalCredential.ps1 -Action Set -Reference hermes` либо замените `hermes` на `codex`. Защита Windows привязана к текущей учётной записи. Программы от её имени могут прочитать сохранённые данные. Для удаления локальной записи используйте `-Action Remove` с той же ссылкой. Доступ отзывается отдельно в Вехе.
