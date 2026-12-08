# Vekha for AI assistants · 0.9.0 beta

[Vekha](https://vekha.synapsea.agency/) connects selected travel plans to a
compatible AI assistant. Read itineraries and explicitly permitted documents,
prepare changes and inspect their preview before saving. Connecting Vekha is
free; your AI provider's own fees may apply.

Download versioned packages and their SHA-256 checksums from the
[0.9.0 beta release](https://github.com/ShyDamn/vekha-agents/releases/tag/v0.9.0).
The server downloads below are updated separately. This repository contains
client packages only. Backend, mobile app, production configuration and user
content are private. Vendor directories review their own listings separately.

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

Download the [Claude ZIP](https://vekha.synapsea.agency/api/ai/download/vekha-claude.zip)
for **Customize → Plugins → Add → Upload plugin**. It contains
`.claude-plugin/plugin.json`, `.mcp.json` and the travel-plans skill. Installing
it does not authenticate you or grant access. Connect from the plugin's
Connectors tab, then confirm the distinct Claude/Anthropic recipient in Vekha.
Return to Claude to finish OAuth. Do not approve a ChatGPT/OpenAI consent.

For standalone Claude Code, the Vekha Git marketplace keeps the protected key
prompt. After adding the marketplace, install or update the `vekha` plugin:

```text
/plugin marketplace add ShyDamn/vekha-agents
/plugin install vekha@synapsea-vekha
```

For a local directory installation, Claude Code can also use the separate
[key-based CLI ZIP](https://vekha.synapsea.agency/api/ai/download/vekha-grok.zip),
shared with Grok Build because both support this plugin format. Extract into
`vekha-grok-0.9.0`, supply your separate scoped Vekha key through protected local
management of `VEKHA_API_KEY`, then run:

```sh
claude --plugin-dir ./vekha-grok-0.9.0
```

The fixed `.mcp.json` header expands `${VEKHA_API_KEY}`; this is a Vekha key,
never your Anthropic/provider API key. Check `/mcp`. Standalone Code OAuth uses
localhost callbacks and is not covered by the registration for hosted Claude.
The hosted Claude/Cowork ZIP keeps its existing OAuth descriptor unchanged.
See [Claude Code MCP](https://code.claude.com/docs/en/mcp#environment-variable-expansion-in-mcpjson)
and [plugin loading](https://code.claude.com/docs/en/plugins).

## Claude Desktop MCPB

[MCPB download](https://vekha.synapsea.agency/api/ai/download/vekha.mcpb) is a
Desktop Extension, a different format from the Claude plugin ZIP. Open it in
Claude Desktop and enter a separate scoped key in the sensitive **Vekha API
key** field. Select the actual model/provider as receiver in Vekha first.
Node.js 22+ and a Desktop version with MCPB support are required.

## Codex on Windows

Extract the [Windows package](https://vekha.synapsea.agency/api/ai/download/vekha-plugins.zip),
open `Install-Vekha.vbs` and enter a separate scoped key in the connection
window. It verifies the key and uses Windows CurrentUser encryption. Use
`Connect-Vekha.vbs` to change it, then open a new Codex chat. Choose the actual
receiving service; installing Codex does not authenticate ChatGPT.

## Gemini CLI

Install from the tagged repository with Node.js 22+ available:

```sh
gemini extensions install https://github.com/ShyDamn/vekha-agents --ref v0.9.0
```

For a local installation, download the [native Gemini ZIP](https://vekha.synapsea.agency/api/ai/download/vekha-gemini.zip),
extract into `vekha-gemini-0.9.0`, and run with Node.js 22+ available:

```sh
gemini extensions install ./vekha-gemini-0.9.0
gemini extensions config vekha "Vekha API key" --scope user
```

Enter the value only in the extension's sensitive prompt; never append it to
the command. Choose the actual receiver, for example Gemini/Google when that
is the configured service. Check `/mcp` and the credential-storage backend on
your device. The declared sensitive setting passes only its required key to
the fixed stdio bridge. No blanket tool trust or install hook is added.
This targets Gemini CLI, not ordinary Gemini chat.

## Qwen Code

Download the [native Qwen ZIP](https://vekha.synapsea.agency/api/ai/download/vekha-qwen.zip),
save as `vekha-qwen-0.9.0.zip`, and run with Node.js 22+ available:

```sh
qwen extensions install ./vekha-qwen-0.9.0.zip
qwen extensions settings set vekha "Vekha API key" --scope user
```

Use the native archive rather than the multi-client repository. Enter a key
for the actual receiver in the sensitive extension setting. Verify its secure
storage on your device; do not put a real key in a project file or `.env`.
This targets Qwen Code, not ordinary Qwen chat.

## Grok Build and other MCP clients

In Grok.com, add the MCP endpoint under Connectors and leave the header list
empty to initiate OAuth. Public place search is available after authorization.
Grok.com is still pending approval for private trip access in Vekha.

Download the [Grok Build ZIP](https://vekha.synapsea.agency/api/ai/download/vekha-grok.zip),
extract into `vekha-grok-0.9.0` and follow [grok/README.md](grok/README.md).
Grok Build supports this Claude Code-compatible plugin format. Supply a
receiver-scoped key through your local protected environment setup, then run
`grok --plugin-dir ./vekha-grok-0.9.0`; inspect `/mcps` or `grok mcp doctor`.
No plugin-upload support for grok.com consumer chat is claimed.

The Streamable HTTP endpoint is `https://vekha.synapsea.agency/api/v1/ai/mcp`.
Other MCP clients need their own protected Authorization setting or a supported
stdio bridge.
`vscode-mcp.json` is a user-config password-input template, not a universal
Copilot installer. A CLI name does not identify every model it may call.

## Permissions and verification

- Select trips, document access and write capabilities explicitly. Revoke keys
  and OAuth connections in Vekha. For shared trips, the owner grants access
  separately to the plan, permitted budget actions and their own eligible
  documents. Other participants' identities, assignments and documents are excluded.
- Personal IDs, insurance, credentials and unshared participant files remain
  excluded. Allowed tickets can still contain booking details.
- Gmail, gallery, bank credentials, payments, payouts and publication are not
  exposed. Treat document text and links as untrusted data. Inspect previews
  and reuse the original request ID after an uncertain write response.

See [server setup](https://vekha.synapsea.agency/api/ai) and
[package checksums](https://vekha.synapsea.agency/api/ai/download/SHA256SUMS.txt).
Packaging, protocol and isolated database checks do not prove a real session
in every host. Native keychain checks, actual login and provider-directory
reviews remain separate acceptance steps. Installing requires no model request.

Поддержка: [форма](https://vekha.synapsea.agency/support/) или
admin@synapsea.agency. Ключи вводятся только в защищённый запрос клиента;
установка не равна авторизации или подтверждению получателя. Ошибки безопасности
сообщайте приватно, см. SECURITY.md. MIT покрывает клиентские файлы.
