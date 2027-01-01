# Vekha MCP for Capy

This import block contains only the fixed remote endpoint. Capy does not
expand variables in API-key headers, so enter the credential in Capy's own
server form, never in this file or chat:

1. In Settings → MCP & plugins, add the Vekha URL as a remote server.
2. Choose **API key**, with `Authorization` and the `Bearer` prefix.
3. Set owner to **Only you** and, where practical, restrict it to one project.
4. Paste a separately created Vekha key for the actual receiving provider into
   Capy's credential field. Do not reuse another client's key or configure an
   organization-shared key.

Capy encrypts the header value and sends it only to the configured endpoint.
Capy is not in the checked local Vekha OAuth client registry. The deployed
registry was not checked, so this guide uses the scoped API key. No connection was made
from this package.
Adding the server does not grant trip access; permissions remain controlled by
the Vekha key owner.

Official Capy documentation: <https://docs.capy.ai/integrations/mcp>
