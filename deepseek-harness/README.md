# Vekha for DeepSeek Harness 0.10.0

Connect Vekha's scoped MCP tools in the DeepSeek Harness Web profile. This beta bundle targets Harness 0.2.2-rc.5 and registers one Streamable HTTP server named `vekha`. It has no package dependencies or installation scripts. [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness)

## Install and connect

1. In Harness, enable **Plugins → Experimental plugins → Custom plugin indexes**. In **Discover → Add index source**, add the HTTPS index URL published by Synapsea. Install **Vekha** after checking that the source is `ShyDamn/vekha-agents`, the bundle directory is `deepseek-harness`, and the installation is pinned to a Git commit. [Custom indexes](https://deepseek-harness.github.io/deepseek-harness/en/guide/plugin-market)
2. In Vekha, open **Settings → AI assistants** and create a scoped key for the actual AI provider. Use public place search for the initial test. Vekha checks the recipient before giving access to personal trips. [Vekha connection guide](https://vekha.synapsea.agency/api/ai)
3. Make the key available as `VEKHA_DEEPSEEK_KEY` through the Harness credential store or your secret manager's process-environment injection. The bundle uses the credential reference and waits when the key is missing. Keep the value out of chat, package files, source control, and shell history. A DeepSeek model API key is separate. [Harness credential store](https://github.com/deepseek-ai/deepseek-harness/tree/master/packages/credentials/credentials-local)
4. In a fresh session, ask the assistant to use Vekha to search for a public landmark, such as Hoan Kiem Lake, Hanoi, VN, in English. Check that Harness actually calls `search_places`. If an existing manually configured server already uses the `vekha` name, disable or remove that manual connection before installing the bundle. [MCP manager behavior](https://github.com/deepseek-ai/deepseek-harness/blob/master/packages/mcp/mcp-manager/README.md)

For a local installation, use the prebuilt npm archive and restart the Web profile:

```sh
dsh plugin --profile web add ./synapsea-dsh-vekha-0.10.0.tgz
dsh --profile web
```

Чтобы отключить интеграцию, удалите или отключите пакет Вехи в Harness. Чтобы закрыть доступ на сервере, отзовите ключ в настройках Вехи.
