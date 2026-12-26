# Веха для Mistral Vibe 0.12.0

Vekha MCP endpoint · `https://vekha.synapsea.agency/api/v1/ai/mcp`

Для Vibe Code архив содержит профиль для ручного подключения. В Work создайте Custom MCP Connector. Версия архива обозначает выпуск файлов подключения.

## Vibe Code

1. В Вехе откройте «Подключить ИИ-клиент». Если в списке получателей доступен Mistral, создайте отдельный ключ с разрешением «Поиск публичных мест». Для этого сценария оставьте все поездки закрытыми. Если записи Mistral нет, потребуется её включение со стороны Вехи.
2. Добавьте блок из файла `vekha.mcp.toml` в `~/.vibe/config.toml` или выполните команду ниже один раз. Если запись `vekha` уже есть, обновите её вместо добавления второй.

```shell
vibe mcp add vekha --url https://vekha.synapsea.agency/api/v1/ai/mcp --transport streamable-http --api-key-env VEKHA_API_KEY --api-key-header Authorization --api-key-format 'Bearer {token}'
```

3. Передайте ключ Vekha через переменную окружения `VEKHA_API_KEY` в той же сессии, из которой запускается Vibe. В PowerShell 7.2+ можно ввести ключ скрыто.

```powershell
$env:VEKHA_API_KEY = Read-Host 'Ключ Vekha' -MaskInput
vibe
```

4. В Vibe проверьте доступность сервера через `/mcp status`. Затем отправьте «Через Веху найди публичное место Eiffel Tower, Paris, FR. Укажи, вызван ли `search_places`». Для первого прогона используйте только публичные места.

[Документация Vibe Code MCP](https://docs.mistral.ai/vibe/code/cli/mcp-servers)

## Vibe Work и Studio

В Vibe Work администратор открывает **Connectors → Add Connector → Custom MCP Connector** и указывает имя `Vekha` и адрес выше. Если Vibe предложит поле Bearer, используйте отдельный ключ для публичного поиска. Vibe определяет способ входа автоматически. Если он выбирает OAuth, сначала нужна совместимая настройка OAuth-клиента Mistral в Вехе.

`mistral-studio-private.json` содержит метаданные для создания закрытого коннектора в Studio. Настройте отдельные пользовательские credentials с заголовком `Authorization: Bearer <ключ Vekha>` в интерфейсе Studio или через его API. Открытый каталог Mistral требует отдельной подачи.

[Документация Vibe Work MCP](https://docs.mistral.ai/vibe/work/web/connectors/mcp-connectors) · [Документация Studio Connectors](https://docs.mistral.ai/studio/connectors/management)

Для первого теста используйте ключ только для поиска публичных мест. После проверки отзовите его в Вехе.

Доступ к поездке можно выдать для Mistral Vibe Work со штатной моделью Mistral. В Вехе создайте отдельный ключ, выберите получателя, поездку и разрешённые действия. Перед сменой провайдера отзовите ключ. Зашифрованные файлы помощнику недоступны.
