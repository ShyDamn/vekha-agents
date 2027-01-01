# Vekha MCP for OpenCode

`opencode.json` configures one remote Streamable HTTP MCP server and contains
only an environment-variable reference. OpenCode is not in the checked local
Vekha OAuth client registry. The deployed registry was not checked, so this
example uses the key header. The server key must be a separate Vekha key created by its owner for
the actual receiving provider.

Copy the `mcp` entry into the OpenCode config for the project or user. Supply
`VEKHA_OPENCODE_API_KEY` through a protected local environment manager before launching
OpenCode. Do not put a real key in the project file, `.env`, chat, or shell
command history. Do not reuse a key from another client.

OpenCode can later show connection state with `/mcps` or `opencode mcp list`.
Neither command was run here because it would make a live request. Installing
this config does not choose a trip or grant any permissions in Vekha.

Official OpenCode documentation: <https://opencode.ai/docs/mcp-servers>
