# Vekha for DeepSeek Harness 0.12.0

Connect Vekha's scoped public-place search through the DeepSeek Harness Web profile. This package supports Harness 0.2.2-rc.5 and registers one Streamable HTTP server named `vekha`, with no package dependencies or installation scripts. It cannot read private trips or documents or change trip plans. [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness)

## Install and connect

1. Download `synapsea-dsh-vekha-0.12.0.tgz` from the [Vekha v0.12.0 release](https://github.com/ShyDamn/vekha-agents/releases/tag/v0.12.0). No custom index is needed.
2. In Vekha, open **Settings → AI assistants** and create a scoped key for the actual AI provider. Use a dedicated key restricted to public place search only. Do not grant trips, documents or write access. Vekha checks the recipient before giving access to personal trips. [Vekha connection guide](https://vekha.synapsea.agency/api/ai)
3. Make the key available as `VEKHA_DEEPSEEK_KEY` through the Harness credential store or your secret manager's process-environment injection. The bundle uses the credential reference and waits when the key is missing. Keep the value out of chat, package files, source control, and shell history. A DeepSeek model API key is separate. [Harness credential store](https://github.com/deepseek-ai/deepseek-harness/tree/master/packages/credentials/credentials-local)
4. In a fresh session, ask the assistant to use Vekha to search for a public landmark, such as Hoan Kiem Lake, Hanoi, VN, in English. Check that Harness actually calls `search_places`. If an existing manually configured server already uses the `vekha` name, disable or remove that manual connection before installing the bundle. [MCP manager behavior](https://github.com/deepseek-ai/deepseek-harness/blob/master/packages/mcp/mcp-manager/README.md)

Install the release archive and restart the Web profile:

```sh
dsh plugin --profile web add ./synapsea-dsh-vekha-0.12.0.tgz
dsh --profile web
```

Чтобы отключить интеграцию, удалите или отключите пакет Вехи в Harness. Чтобы закрыть доступ на сервере, отзовите ключ в настройках Вехи.
