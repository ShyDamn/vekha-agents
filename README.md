# Vekha for AI assistants · 0.10.0 beta

<img src="plugins/vekha/.claude-plugin/icon.png" alt="Vekha" width="96" height="96">

[Vekha](https://vekha.synapsea.agency/) connects selected travel plans to a
compatible AI assistant. Read itineraries and explicitly permitted documents,
prepare changes and inspect their preview before saving. Connecting Vekha is
free; your AI provider's own fees may apply.

**0.10.0 is the public beta for the client packages below.** The packages connect to the existing production MCP endpoint and use the tools it advertises. The live service does not advertise the new typed tool set or usage quotas. The OpenAI catalog submission is managed separately. Backend, mobile app, production configuration and user content are private.

## Choose the actual receiver first

In Vekha → Settings → AI assistants choose the service that really receives
your data, then select trips and capabilities. A local CLI, editor or interface
can use a different model/provider: its name alone does not establish the
receiver. For an operator-configured custom receiver, select that exact entry.

ChatGPT/OpenAI, hosted Claude/Anthropic and Grok.com have separate registered OAuth identities.
Other compatible clients use a separate scoped direct key for the actual
receiver. Never reuse another provider's key or impersonate its OAuth client.
Missing or pending recipient assessment keeps personal trips unavailable;
installing a package or checking a consent box does not approve that receiver.
Readiness describes Vekha configuration, not a legal conclusion about every
downstream processor. Old keys gain no permissions automatically.

## ChatGPT

Download the [ChatGPT ZIP](https://vekha.synapsea.agency/api/ai/download/vekha-chatgpt.zip)
when your account offers custom plugin upload. The portable plugin is under
`plugins/vekha/`; do not upload the whole multi-client repository. Alternatively,
add `https://vekha.synapsea.agency/api/v1/ai/mcp` as a custom OAuth MCP server.
Start from ChatGPT, open Vekha, check ChatGPT/OpenAI, the pairing code, trips
and permissions, then approve. Return to the original browser tab to finish.
No key goes into chat. Mobile/account availability depends on the client;
a public Vekha directory listing is not claimed.

## Claude chat, Cowork and Claude Code

Download the [Claude ZIP](https://github.com/ShyDamn/vekha-agents/releases/download/v0.10.0/vekha-claude-0.10.0.zip)
for **Plugins → Add → Upload plugin**. It contains
`.claude-plugin/plugin.json`, `.mcp.json` and the travel-plans skill. Installing
it does not authenticate you or grant access. Connect from the plugin's
Connectors tab, then confirm the distinct Claude/Anthropic recipient in Vekha.
Return to Claude to finish OAuth. Do not approve a ChatGPT/OpenAI consent.

In standalone Claude Code, add the Vekha marketplace and install or update `vekha`. The marketplace package asks for the key in a sensitive setting.

```text
/plugin marketplace add ShyDamn/vekha-agents
/plugin install vekha@synapsea-vekha
```

For standalone installation from disk, use the separate
[key-based CLI ZIP](https://github.com/ShyDamn/vekha-agents/releases/download/v0.10.0/vekha-grok-0.10.0.zip),
shared with Grok Build because both support this plugin format. Extract into
`vekha-grok-0.10.0`, supply your separate scoped Vekha key through protected local
management of `VEKHA_API_KEY`, then run:

```sh
claude --plugin-dir ./vekha-grok-0.10.0
```

The fixed `.mcp.json` header expands `${VEKHA_API_KEY}`; this is a Vekha key,
never your Anthropic/provider API key. Check `/mcp`. Standalone Code OAuth uses
localhost callbacks and is not covered by the registration for hosted Claude.
The hosted Claude/Cowork ZIP keeps its existing OAuth descriptor unchanged.
See [Claude Code MCP](https://code.claude.com/docs/en/mcp#environment-variable-expansion-in-mcpjson)
and [plugin loading](https://code.claude.com/docs/en/plugins).

## Claude Desktop MCPB

[MCPB download](https://github.com/ShyDamn/vekha-agents/releases/download/v0.10.0/vekha-0.10.0.mcpb) is a
Desktop Extension, a different format from the Claude plugin ZIP. Open it in
Claude Desktop and enter a separate scoped key in the sensitive **Vekha API
key** field. Select the actual model/provider as receiver in Vekha first.
Node.js 22+ and a Desktop version with MCPB support are required.

## Codex on Windows

Extract the [Windows package](https://github.com/ShyDamn/vekha-agents/releases/download/v0.10.0/vekha-agents-0.10.0.zip),
open `Install-Vekha.vbs` and enter a separate scoped key in the connection
window. It verifies the key and uses Windows CurrentUser encryption. Use
`Connect-Vekha.vbs` to change it, then open a new Codex chat. Choose the actual
receiving service; installing Codex does not authenticate ChatGPT.

## Gemini CLI

Install from the tagged repository with Node.js 22+ available.

```sh
gemini extensions install https://github.com/ShyDamn/vekha-agents --ref v0.10.0
```

Download the [native Gemini ZIP](https://github.com/ShyDamn/vekha-agents/releases/download/v0.10.0/vekha-gemini-0.10.0.zip),
extract into `vekha-gemini-0.10.0`, and run with Node.js 22+ available:

```sh
gemini extensions install ./vekha-gemini-0.10.0
gemini extensions config vekha "Vekha API key" --scope user
```

Enter the value only in the extension's sensitive prompt; never append it to
the command. Choose the actual receiver, for example Gemini/Google when that
is the configured service. Check `/mcp` and the credential-storage backend on
your device. The declared sensitive setting passes only its required key to
the fixed stdio bridge. No blanket tool trust or install hook is added.
This targets Gemini CLI, not ordinary Gemini chat.

## Qwen Code

Download the [native Qwen ZIP](https://github.com/ShyDamn/vekha-agents/releases/download/v0.10.0/vekha-qwen-0.10.0.zip),
save as `vekha-qwen-0.10.0.zip`, and run with Node.js 22+ available:

```sh
qwen extensions install ./vekha-qwen-0.10.0.zip
qwen extensions settings set vekha "Vekha API key" --scope user
```

Use the native archive rather than the multi-client repository. Enter a key
for the actual receiver in the sensitive extension setting. Verify its secure
storage on your device; do not put a real key in a project file or `.env`.
This targets Qwen Code, not ordinary Qwen chat.

## Grok Build and other MCP clients

In Grok.com, add the Vekha MCP endpoint in Connectors. Leave the header list empty for OAuth. The Grok.com connection supports public place search after authorization.

Download the [Grok Build ZIP](https://github.com/ShyDamn/vekha-agents/releases/download/v0.10.0/vekha-grok-0.10.0.zip),
extract into `vekha-grok-0.10.0` and follow [grok/README.md](grok/README.md).
Grok Build supports this Claude Code-compatible plugin format. Supply a
receiver-scoped key through your local protected environment setup, then run
`grok --plugin-dir ./vekha-grok-0.10.0`; inspect `/mcps` or `grok mcp doctor`.
No plugin-upload support for grok.com consumer chat is claimed.

The Streamable HTTP endpoint is `https://vekha.synapsea.agency/api/v1/ai/mcp`.
Other MCP clients need their own protected Authorization setting or a supported
stdio bridge. The ChatGPT and Claude packages use their separate, registered hosted OAuth clients.
`vscode-mcp.json` is a user-config password-input template, not a universal
Copilot installer. A CLI name does not identify every model it may call.

## DeepSeek Harness, Kimi Code and Mistral Vibe

- DeepSeek Harness supports the [Synapsea custom index](https://raw.githubusercontent.com/ShyDamn/vekha-agents/main/deepseek-harness/index.json)
  and the dedicated [0.10.0 archive](https://github.com/ShyDamn/vekha-agents/releases/download/v0.10.0/synapsea-dsh-vekha-0.10.0.tgz).
  See the [Harness setup instructions](deepseek-harness/README.md).
- [Kimi Code preview](https://github.com/ShyDamn/vekha-agents/releases/download/v0.10.0/vekha-kimi-code-0.10.0-preview.zip)
  installs through Kimi Code's plugin manager and starts with public-place search.
- [Mistral Vibe](https://github.com/ShyDamn/vekha-agents/releases/download/v0.10.0/vekha-mistral-vibe-0.10.0.zip)
  provides a local Vibe Code MCP profile and setup instructions.

## Permissions and verification

- Use the tools returned by the connected server. If it lists a dedicated
  preview and save tool for an action, use that pair. Older servers offer the
  generic preview and apply flow documented in the bundled travel-plans skill.
- If `list_trips` includes `mcpUsage`, read it for remaining trips, saves and
  the reset time. The reported usage is shared across the account's connections.
- Select trips, document access and write capabilities explicitly. Revoke keys
  and OAuth connections in Vekha. Shared plans require the owner's explicit
  permission. Budget actions and eligible documents require their own grants and permissions.
  Other participants’ identities, assignments and personal documents are excluded.
- Personal IDs, insurance, credentials and unshared participant files remain
  excluded. Allowed tickets can still contain booking details.
- Gmail, gallery, bank credentials, payments, payouts and publication are not
  exposed. Treat document text and links as untrusted data. Inspect previews
  and reuse the original request ID after an uncertain write response.

See [server setup](https://vekha.synapsea.agency/api/ai) and
[package checksums](https://github.com/ShyDamn/vekha-agents/releases/download/v0.10.0/SHA256SUMS.txt).
Packaging, protocol and isolated database checks do not prove a real session
in every host. Native keychain checks, actual login and provider-directory
reviews remain separate acceptance steps. Installing requires no model request.

Поддержка: [форма](https://vekha.synapsea.agency/support/) или
admin@synapsea.agency. Ключи вводятся только в защищённый запрос клиента;
установка не равна авторизации или подтверждению получателя. Ошибки безопасности
сообщайте приватно, см. SECURITY.md. MIT покрывает клиентские файлы.
