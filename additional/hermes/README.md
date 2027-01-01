# Vekha MCP for Hermes Agent on Windows

Hermes accepts remote MCP headers but its documented config does not describe
environment-variable expansion or a protected header store. Do not put a Vekha
key directly in `config.yaml`. Use this stdio adapter instead. Hermes passes
only the non-secret reference `hermes`; the adapter reads that user's DPAPI
protected credential and forwards MCP requests through Vekha's existing fixed
endpoint bridge.

1. Extract `vekha-mcp-client-addons-<version>.zip` into a private folder on
   the Windows host that runs Hermes. Keep the included `marketplace/` and
   `claude-desktop/` folders beside each other.
2. From an interactive PowerShell window, run
   `Vekha-LocalCredential.ps1 -Action Set -Reference hermes`. The prompt reads
   the key as a SecureString and stores it with Windows CurrentUser DPAPI under
   `%LOCALAPPDATA%\Synapsea\Vekha\local-credentials\hermes.dpapi`.
3. Copy `config.yaml.example` into `~/.hermes/config.yaml` and replace only the
   adapter path with its extracted absolute path. The `VEKHA_CREDENTIAL_REF`
   value is an identifier, not a token.
4. Restart Hermes. To rotate, repeat Set for the same reference. To revoke the
   local copy, run `Vekha-LocalCredential.ps1 -Action Remove -Reference hermes`
   and separately revoke the key in Vekha.

Use a new reference and a different Vekha key for every client. Do not pass a
key as a command argument, environment value, chat message or config text. This
adapter is Windows-only and requires PowerShell plus Node.js. No key was
entered, no agent profile was changed and no live MCP request was made here.

Hermes MCP reference: <https://github.com/NousResearch/hermes-agent/blob/main/skills/autonomous-ai-agents/hermes-agent/references/native-mcp.md>
