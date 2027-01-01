# Ручные карточки и точные поля

Карточки описывают только документированный путь поставщика. Секреты вводить исключительно в защищённую форму соответствующего клиента, если владелец отдельно одобрит подключение. Никакой шаг ниже не выполнялся.

### chatgpt-dots

- **Канал:** Dots использует уже подключённые ChatGPT plugins/apps. Для custom MCP нужен поддерживаемый ChatGPT web workspace; точный аккаунт и права workspace не подтверждены.
- **Действие:** проверить существующее приложение Vekha в ChatGPT → Plugins/Apps. Если его там нет, подключение и workspace publication согласует администратор по обычному ChatGPT custom-MCP flow. В Dots отдельный URL или импортируемая схема не подтверждены.
- **Поля:** используйте только существующую Vekha app-конфигурацию; новый `url`, OAuth client или grant для Dots здесь не задаётся.
- **Не подтверждено:** доступность Vekha в конкретном аккаунте Dots, workspace permissions и успешная авторизация.
- **Источники:** [Dots connections](https://help.openai.com/en/articles/20001529-dots-privacy-security-and-safety-faqs), [ChatGPT custom MCP](https://help.openai.com/en/articles/12584461-connecting-custom-mcp-servers-in-chatgpt).

### grok-bot

- **Канал:** `Connect apps → Add a custom connector → Remote HTTPS`.
- **Поля:** URL `https://vekha.synapsea.agency/api/v1/ai/mcp`; custom header name `Authorization`; value `Bearer <личный Vekha API key>`; затем `Add plugin`.
- **Секрет:** не вставлять в файл, clipboard history, install link или репозиторий. Хранить и вводить только в UI поставщика.
- **Не подтверждено:** доступность функции/политика команды и совместимость Vekha tools. Запись OAuth client в локальном исходнике Vekha сама по себе не подтверждает redirect flow Grok Bot.
- **Источники:** [Grok Bot MCP](https://docs.grok.com/grok-bot/mcp), [Computer and apps](https://docs.grok.com/grok-bot/computer-and-apps).

### muse

- **Идентификация:** Muse from Meta, подтверждённая по описанию приложения и иконке; не Muse Code.
- **Канал:** `Settings → Connectors → Create custom connector`.
- [Пример проверки](muse-probe.json) содержит четыре запроса к Вехе. Формат импорта Muse не подтверждён. Вводить ключ разрешённого получателя можно только в Secure Credentials Store. Если нет защищённой подстановки, остановитесь.
- Передайте коннектору по одному объекту JSON через `POST https://vekha.synapsea.agency/api/v1/ai/mcp`. Используйте `Content-Type: application/json`, `Accept: application/json, text/event-stream` и заголовок `Authorization` со схемой Bearer из хранилища. Запретите перенаправления.
- После `initialize` проверьте согласованную версию и передавайте её в `MCP-Protocol-Version`. Подтвердите инициализацию, затем получите список инструментов. Продолжайте только если `describe_plan_commands` доступен и у него есть `readOnlyHint: true`. Последний запрос читает описание полей `trip.setDates`. Ошибки HTTP, JSON-RPC и `isError` означают, что проверка не прошла.
- Работоспособность такого коннектора внутри Muse ещё предстоит проверить.
- **Источники:** [Meta Custom Connectors](https://www.meta.com/en-gb/help/superintelligence/1687253048996149/), [Muse from Meta](https://apps.apple.com/us/app/muse-from-meta/id6760173601).

### antigravity

- **Канал:** Antigravity `MCP Servers` UI либо пользовательский `~/.gemini/config/mcp_config.json`.
- **Документированные поля remote entry:** `mcpServers.vekha.serverUrl`; заголовки — `mcpServers.vekha.headers.Authorization`.
- **Значения:** `serverUrl=https://vekha.synapsea.agency/api/v1/ai/mcp`; `Authorization=Bearer <личный Vekha API key>`.
- **Секрет:** не записывать в постоянный JSON. Поддержка защищённой подстановки секрета в удалённый header в проверенной документации не подтверждена, поэтому шаблон файла не поставляется.
- **Не подтверждено:** handshake, инструменты и допустимые права ключа в используемой версии.
- **Источник:** [Antigravity MCP](https://antigravity.google/docs/mcp/).

### t3-code

- **Канал:** `Settings → Tools`; выбрать project scope или environment scope. Environment может передать server всем агентам в нём.
- **Файл:** [`t3code.settings.json`](t3code.settings.json) — документированная форма settings, сервер выключен (`enabled: false`).
- **Поля после отдельного одобрения:** `mcpServers.vekha.url`; `mcpServers.vekha.headers.Authorization`; переменная `VEKHA_T3_API_KEY`. T3 поддерживает `${NAME}` interpolation; в UI credential следует пометить Secret.
- **Действие:** выбрать минимальный scope, сохранить отдельный T3 секрет, проверить tool list и только после решения владельца изменить `enabled` с `false` на `true`. Не добавлять рабочий ключ в файл.
- **Не подтверждено:** установленная сборка T3, выбранные агенты и совместимость Vekha tools.
- **Источник:** [T3 Code Tools](https://github.com/pingdotgg/t3code/blob/main/docs/user/tools.md).

### devin

- **Канал:** только Devin CLI подтверждён документацией. Личный файл — `.devin/mcp_config.local.json` (локальный override, предназначенный для личных настроек); не использовать синхронизируемый project config для ключа.
- **Файл:** [`devin.mcp_config.local.example.json`](devin.mcp_config.local.example.json) показывает `mcpServers.vekha.url`, `transport: "http"`, `disabled: true`, пустые `headers`.
- **Поля после отдельного одобрения:** URL `https://vekha.synapsea.agency/api/v1/ai/mcp`; header `Authorization: Bearer <личный Vekha API key>` в локальном override. Для включения заменить `disabled` с `true` на `false`; ключ хранить только в локальном файле/секретном окружении, не в project config.
- **Не подтверждено:** hosted Devin web MCP, версия CLI и совместимость с Vekha.
- **Источники:** [Configuration](https://docs.devin.ai/cli/extensibility/mcp/configuration), [Overview](https://docs.devin.ai/cli/extensibility/mcp/overview).

### manus

- **Канал:** `Connectors → Create → Add MCP by URL`.
- **Поля:** MCP URL `https://vekha.synapsea.agency/api/v1/ai/mcp`; в custom headers — name `Authorization`, value `Bearer <личный Vekha API key>`; затем подключить к нужному Manus Project только если согласовано.
- **Секрет:** отдельное поле Custom API secret не считать автоматической подстановкой в MCP headers. Поддержка `${ENV}` и точная JSON import schema не подтверждены.
- **Не подтверждено:** Vekha end-to-end, права project и exact import schema.
- **Источники:** [Manus connectors](https://manus.im/features/connectors), [Custom Bearer header example](https://manus.im/connectors/apify).

### lovable

- **Канал:** `Connectors → Add custom → MCP server`.
- **Поля:** server URL `https://vekha.synapsea.agency/api/v1/ai/mcp`; Authentication `Bearer token or API key`; в защищённое поле ввести личный Vekha key. Подключение личное; sharing с workspace — отдельное действие.
- **Действие:** не делиться setup до проверки permission scope. Desktop local stdio connector не нужен для удалённого URL.
- **Не подтверждено:** наличие connector в конкретном workspace и совместимость Vekha.
- **Источники:** [Custom MCP](https://docs.lovable.dev/integrations/custom-mcp), [Desktop app](https://docs.lovable.dev/integrations/desktop-app).

### replit-agent

- **Канал:** `Settings → Integrations → Manage integrations → Add custom → Add workspace/personal MCP server`.
- **Поля:** Base URL `https://vekha.synapsea.agency/api/v1/ai/mcp`; authentication method — API key/header по UI; дополнительные headers — `Authorization: Bearer <личный Vekha API key>`.
- **Область действия:** выбрать personal scope, если workspace sharing не одобрен. Не создавать install link с секретом.
- **Не подтверждено:** tenant access, выбранный scope и Vekha совместимость.
- **Источник:** [Replit connect via MCP](https://docs.replit.com/build/connect-via-mcp).

### openclaw

- **Канал:** gateway config (`mcp.servers`) или `Settings → MCP`.
- **Файл:** [`openclaw.config.json`](openclaw.config.json) использует JSON-форму; `enabled: false`, header с `${VEKHA_OPENCLAW_API_KEY}`.
- **Поля после отдельного одобрения:** URL `https://vekha.synapsea.agency/api/v1/ai/mcp`; transport `streamable-http`; переменная `VEKHA_OPENCLAW_API_KEY` должна быть задана в защищённой среде Gateway, не в config.
- **Действие:** получить tool list отдельно, затем разрешить только проверенные имена через supported filter. Здесь filter отсутствует, так как фактические имена не проверялись. После отдельного допуска изменить `enabled` с `false` на `true`.
- **Не подтверждено:** установлен ли Gateway, его approval policy и tool list.
- **Источники:** [MCP tools](https://docs.openclaw.ai/tools/mcp), [Gateway secrets and env](https://docs.openclaw.ai/gateway/config-secrets-env).

### github-copilot

- **Канал A, локально:** VS Code workspace `.mcp.json` или Copilot MCP config. Файл [`github-copilot-vscode.mcp.json`](github-copilot-vscode.mcp.json) использует portable `mcpServers` form и env reference `VEKHA_API_KEY`. VS Code может подключаться при загрузке конфигурации; не импортировать его без одобрения.
- **Канал B, cloud agent:** repository GitHub MCP settings. Файл [`github-copilot-cloud-agent.mcp.json`](github-copilot-cloud-agent.mcp.json) использует documented `type`, `url`, `headers`, `tools`; секрет в GitHub repository secrets/variables только под именем `COPILOT_MCP_VEKHA_API_KEY`.
- В облачной конфигурации разрешён только `describe_plan_commands`. Он возвращает описание полей команды. Перед подключением GitHub Code Review проверьте, что сервер указывает `readOnlyHint: true` в `tools/list`. При отсутствии инструмента остановитесь. Не включайте все инструменты через `*`.
- Проверьте политику GitHub и права репозитория. Проверка в вашей учётной записи пока не выполнялась.
- **Источники:** [Copilot app](https://docs.github.com/en/copilot/how-tos/github-copilot-app/customize-github-copilot-app), [Copilot MCP settings](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/configure-mcp-servers), [VS Code MCP config](https://code.visualstudio.com/docs/agents/reference/mcp-configuration).

### microsoft-copilot

- **Подтверждённый продукт/канал:** Copilot Studio. Это не подтверждение generic MCP setup для consumer Microsoft Copilot.
- **UI:** `Tools → Add a tool → New tool → Model Context Protocol`.
- **Поля из documented auth flow:** Server URL `https://vekha.synapsea.agency/api/v1/ai/mcp`; Authentication `API key`; location/type `Header`; header name `Authorization`.
- **Остановиться до сохранения:** не подтверждено, позволяет ли UI задать полное значение `Bearer <key>` или добавляет префикс автоматически. Проверить это в документации/tenant UI до ввода ключа. Не публиковать agent и не добавлять channel.
- **Не подтверждено:** tenant policy/licence, header value semantics, Vekha auth compatibility и публикация.
- **Источники:** [Add existing MCP server](https://learn.microsoft.com/en-us/microsoft-copilot-studio/mcp-add-existing-server-to-agent), [Publish channels](https://learn.microsoft.com/en-us/microsoft-copilot-studio/agents-experience/publication-fundamentals-publish-channels).

### perplexity-computer

- **Канал:** account `Plugins → Add custom → Add MCP connector`; organizations may have an admin-managed path.
- **Поля:** `Name=Vekha`; `URL=https://vekha.synapsea.agency/api/v1/ai/mcp`; `Transport=Streamable HTTP`; `Authentication=API Key`; в поле key ввести только сам личный key — documented mode добавляет `Bearer`.
- **Секрет:** не класть в CLI argument, файл, URL, connector name или shared install material. Произвольные headers в documented form отсутствуют.
- **Не подтверждено:** account/org availability, policy и Vekha key scope.
- **Источник:** [Adding custom remote connectors](https://www.perplexity.ai/help-center/en/articles/13915507-adding-custom-remote-connectors).

### kiro

- **Канал:** IDE/CLI; project `.kiro/settings/mcp.json` или user `~/.kiro/settings/mcp.json`. Web/Mobile имеют отдельный setup surface и не используют OAuth config field из IDE/CLI.
- **Файл:** [`kiro.mcp.json`](kiro.mcp.json) использует `mcpServers.vekha.url`, `headers.Authorization`, `disabled: true` и `${VEKHA_KIRO_API_KEY}`.
- **Поля после отдельного одобрения:** URL `https://vekha.synapsea.agency/api/v1/ai/mcp`; отдельный environment secret `VEKHA_KIRO_API_KEY`; IDE/CLI должны получить разрешение на чтение именно этой переменной. После отдельного допуска изменить `disabled` с `true` на `false`. Не добавлять `autoApprove`.
- **Не подтверждено:** установленная поверхность/версия, env permission, Vekha compatibility и permissions конкретного ключа.
- **Источники:** [MCP overview](https://kiro.dev/docs/mcp/), [JSON configuration](https://kiro.dev/docs/mcp/configuration/), [Sharing](https://kiro.dev/docs/mcp/share/).
