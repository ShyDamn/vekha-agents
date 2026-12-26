# Vekha for Kimi Work 0.12.0 — public place search preview

This package exposes only `search_places` for public landmarks and venues.
Use a dedicated Vekha key with public place search enabled and no selected trips,
document, finance, member or write permissions. The key stays in the host's
protected credential setting, never in a conversation or shared project file.

This package sends only public place queries to Vekha. It cannot access private
trip data or documents. Install it from the release archive; it is not in the
Kimi catalog.
