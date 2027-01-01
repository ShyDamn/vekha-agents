# Vekha MCP for Codex

Use the local stdio adapter when you want a per-user Windows DPAPI reference
instead of placing a bearer token in `config.toml` or a process environment.
The example registers only the MCP server and a non-secret reference. The
adapter's endpoint is fixed to Vekha.

1. Extract `vekha-mcp-client-addons-<version>.zip` into a private folder on
   the Windows host that runs Codex. Keep the included `marketplace/` and
   `claude-desktop/` folders beside each other.
2. From an interactive PowerShell window, run
   `Vekha-LocalCredential.ps1 -Action Set -Reference codex` and enter a
   dedicated, least-privilege Vekha API key at the secure prompt.
3. Copy `stdio-mcp.toml.example` into your user Codex `config.toml` and replace
   only the adapter path with its extracted absolute path.
4. Restart Codex and confirm its MCP server status. To remove the local secret,
   run `Vekha-LocalCredential.ps1 -Action Remove -Reference codex`; revoke the
   API key separately in Vekha.

Use a new key for each client. Do not configure shared credentials for other
users. This Windows adapter does not install a profile, open a connection from
this workspace, or make any MCP tool call during setup.

Codex MCP reference: <https://learn.chatgpt.com/docs/extend/mcp>
