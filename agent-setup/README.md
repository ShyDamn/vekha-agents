# Настройка клиентов Вехи

[Каталог](catalog.json) содержит ссылки на документацию поставщиков. [Инструкции](manual-cards.md) описывают подключение каждого клиента. В [общем списке](../CLIENTS.md) есть ссылки на остальные пакеты.

В этих четырнадцати клиентах импорт, вход и вызовы **не выполнялись**. Примеры Kiro, T3 Code, Devin CLI и OpenClaw отключены по умолчанию. Облачный GitHub Copilot ограничен одним инструментом. Перед включением проверьте в `tools/list` его имя и признак `readOnlyHint`. Нужен отдельный доступ Вехи для фактического получателя данных.

Важно не публиковать личные ключи. Используйте защищённое хранилище клиента. Контракт для Muse в `muse-probe.json` содержит примеры запросов к Вехе, совместимость с импортом Muse не подтверждена.

## Файлы с документированной формой

- `github-copilot-vscode.mcp.json` — локальный формат VS Code с env reference; загрузка может инициировать соединение, поэтому не импортировать до отдельного разрешения.
- `github-copilot-cloud-agent.mcp.json` — GitHub cloud-agent shape; ровно один явно указанный tool.
- `kiro.mcp.json` — Kiro IDE/CLI, `disabled: true`. После отдельного допуска заменить только `disabled` на `false`.
- `t3code.settings.json` — T3 Code settings shape, `enabled: false`. После отдельного допуска заменить только `enabled` на `true`.
- `devin.mcp_config.local.example.json` — только локальный Devin CLI override, `disabled: true`, без ключа. После отдельного допуска заменить только `disabled` на `false`, а key вне файла добавить в local override.
- `openclaw.config.json` — OpenClaw gateway shape, `enabled: false`. После отдельного допуска заменить только `enabled` на `true`.

Все шаблоны используют production URL только как адрес из прочитанного манифеста Vekha. Ни один файл не является разрешением на подключение к рабочему сервису.
