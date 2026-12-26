# Vekha for Kimi Code 0.12.0 · preview

Vekha searches public landmarks and attractions from Kimi Code CLI. This preview exposes the `search_places` tool.

1. Extract the ZIP to a folder so `kimi.plugin.json` is at the folder root.
2. In Kimi Code, enter `/plugins install <absolute-path-to-extracted-folder>`, then run `/reload` or start a new session. To install a hosted package, use `/plugins install <HTTPS-ZIP-URL>`.
3. Before starting Kimi Code, set `VEKHA_API_KEY` using your local secret manager. Use a Vekha key issued for the intended Kimi client with permission for public place search. Keep the key out of the archive and conversation.
4. In a new session, ask for a public place, for example: “Use Vekha to find Eiffel Tower, Paris, FR, in English.” Check that Kimi calls `search_places`. Use a separate dedicated key with no trips, documents, or write permissions.

This package is available as an archive and is not in the Kimi catalog. Revoke
its dedicated key in Vekha to end access.

[Kimi Code plugin installation](https://www.kimi.com/code/docs/en/kimi-code-cli/customization/plugins.html#installation-and-management) · [MCP configuration](https://www.kimi.com/code/docs/en/kimi-code-cli/customization/plugins.html#mcp-servers-in-plugins)
