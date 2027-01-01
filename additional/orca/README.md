# Vekha MCP for Orca

Import this `mcpServers` block in Orca's Settings → MCP servers → Custom
server. The block has no credential. In **Edit details**, configure the
`Authorization` header using a separate Vekha API key for the actual receiving
provider. Orca keeps remote headers private and encrypted when the host has a
keychain; it does not save them on hosts without one.

Limit the entry to the intended agents and workspaces on that host. Do not use
an organization-wide shared key, and do not copy credentials between Orca
hosts. Orca is not in the checked local Vekha OAuth client registry. The
deployed registry was not checked, so the connection uses the user's own API key. Adding a server does not
grant trips or permissions in Vekha.

The config is an import file only. No Orca host, agent, workspace or server was
changed, and no live MCP request was made.

Official Orca documentation: <https://orca.dev/docs/agents/mcp-servers>
