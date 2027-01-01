# Vekha MCP for Grok Build

This is the Grok Build `mcp.json` format. It uses Grok's documented
`${env:NAME}` interpolation; the key is not included in the file. Add its
contents to `~/.cursor/mcp.json` for the local Agents Window/TUI, or to the
project's `.cursor/mcp.json` if only that workspace should see it. Remote
servers in Grok Build do not use `envFile`.

Create a separate Vekha API key for the actual receiving service and supply it
through protected local environment management as `VEKHA_GROK_API_KEY`. Do not put
the key in chat, a URL, source control, or a saved shell command. Do not reuse
another client's key. Configure the server and tools in Grok Build, then inspect
`/mcps` or `grok mcp doctor` only when you intend to make a live connection.
These checks were not run here.

This file is a native MCP configuration, not a marketplace listing or a
one-click installation. Adding it does not grant Vekha trip permissions.

Official Grok Build documentation:
<https://docs.grok.com/build/agents-window/mcp>
