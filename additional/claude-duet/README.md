# Vekha in Claude Duet

Claude Duet can use Claude custom connectors. Add the Vekha remote MCP URL in
the Claude account's Connectors settings and choose Claude's OAuth client
(CIMD). The checked Vekha source registry has Claude's client ID and exact
redirect URI. The deployed service was not checked, so no live compatibility is
claimed. If the deployed service does not offer that OAuth path, choose API key
and enter a separately created Vekha key for the actual receiving service in
Claude's credential form as an Authorization bearer key. Do not put it in a
plugin file or chat.

Keep this a personal connector. Do not configure a team-wide connector with a
shared key: everyone using that connector would act through the same Vekha
credential. A team or enterprise connector requires the organization's
authorized owner and separate review; this file does not set one up.

No connector was created and no MCP request was sent. A connector does not
grant trips or capabilities; the
Vekha key owner controls those separately.

Official Claude sources:

- <https://support.claude.com/en/articles/11175166-get-started-with-custom-connectors-using-remote-mcp>
- <https://support.claude.com/en/articles/17631495-get-started-with-claude-duet>
