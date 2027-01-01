# Vekha MCP for Pi

This is a user-level Streamable HTTP MCP configuration for Pi. It contains no
credential. Create a separate Vekha API key for the service that will actually
receive the data, then provide it through Pi's documented environment-variable
expansion as `VEKHA_PI_API_KEY`. Keep it out of the project, chat, command history
and this file. Do not reuse a key from another client.

Copy the `mcpServers.vekha` entry into `~/.pi/agent/mcp.json`. Pi can sign in
to OAuth servers itself, but Pi is not in the checked local Vekha OAuth client
registry. The deployed registry was not checked; this entry uses a key header. Pi's `/mcp` or
`pi mcp list` can later show whether the server connected. Those commands were
not run here because they would make a live request.

Installing this config does not select trips or grant access. Apply only the
permissions approved for this client and receiver in Vekha. Read the Vekha
travel-plans skill before any later trip operation.

Official Pi documentation: <https://github.com/earendil-works/pi/blob/main/packages/coding-agent/docs/mcp.md>
