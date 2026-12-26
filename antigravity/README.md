# Vekha for Google Antigravity

Search for public landmarks by name or area. This package exposes only
`search_places`. Each search sends the query and any location supplied to
the Vekha server. Use public place names and keep private addresses out of queries.

1. In Vekha, open AI assistants and create a separate key for public place search.
   Leave all trips unselected. Never paste the key into a chat, command or project.
2. From the root of the downloaded public repository, run
   `agy plugin validate --strict ./antigravity` and `agy plugin install ./antigravity`.
3. Open `/plugin`, enable Vekha and enter that key in the plugin settings.
4. Try “Find the Temple of Literature in Hanoi.” Check the city and result before using it.

To stop access, revoke this key in Vekha and disable the plugin in Antigravity.
To update, download the current plugin directory and repeat validation and installation.

[Setup and support](https://vekha.synapsea.agency/api/ai) · [Google's plugin guide](https://antigravity.google/docs/build-plugins/)
