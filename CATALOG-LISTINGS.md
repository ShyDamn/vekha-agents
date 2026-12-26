# Vekha package artwork and listing copy · 0.12.0

Brand assets and ready-to-use listing text for compatible AI clients.

## Approved artwork

- PNG: `branding/vekha-icon.png` — 1024 × 1024, dark square, ivory V and orange point.
- SVG: `branding/vekha-icon.svg` — scalable equivalent of the same mark.
- The OpenAI package references its supported SVG icon field. The Vekha
  Claude plugin package references its supported PNG icon field. MCPB uses
  its `icon` field. Gemini CLI and Qwen Code extension manifests have no icon
  field; attach the standalone PNG only in a catalogue form that has an image
  upload. Do not invent manifest keys for clients without that capability.

## Shared English listing

**Name:** Vekha

**Tagline:** Travel, planned in Vekha

**Description:** Plan and coordinate the Vekha trips you select. Read itineraries
and checklists; access budgets, participants and explicitly permitted legacy
travel documents only under their separate permissions. Sealed or encrypted
Vekha files stay unavailable, and assistants cannot add new documents. Preview
edits before saving. A fixed-time itinerary
change is applied only after the account owner approves the exact change in
Vekha; tickets and bookings are never changed. Personal identity documents,
insurance and unshared participant files stay unavailable. Free accounts get
one trip and ten MCP saves per UTC month; active Vekha Plus accounts get five
trips and 100 saves. Plus is RUB 449 for one calendar month, ordered separately
with no automatic renewal. This connector cannot access email, your photo
library, bank credentials or payments.

## Shared Russian listing

**Название:** Веха

**Короткое описание:** Поездки, спланированные в Вехе

**Описание:** Планируйте выбранные поездки Вехи и работайте с маршрутами и
списками дел. Бюджеты, участники и разрешённые существующие документы доступны
только при отдельно выданных правах. Зашифрованные карточки и файлы недоступны
помощнику; документы добавляют в приложении Вехи. Перед сохранением изменений
показывается предпросмотр. Изменение закреплённого времени применяется
только после точного подтверждения владельцем аккаунта в Вехе и меняет план, но
не билет или бронь. Личные документы, страховки и закрытые документы участников
недоступны. Бесплатно: одна поездка и 10 сохранений MCP за месяц UTC; Vekha Plus:
пять поездок и 100 сохранений. Plus стоит 449 ₽ за календарный месяц; каждый
период покупается отдельно, автопродления нет. Нет доступа к почте, галерее,
банковским данным или платежам.

## Client-specific notes for external forms

- **ChatGPT / OpenAI:** the 0.12.0 package has OpenAI MCP metadata and a
  supported SVG logo reference. OAuth is a separate OpenAI receiver identity.
- **Claude:** the hosted-plugin package and Claude Desktop MCPB are distinct
  formats. Hosted Claude uses its separate receiver identity; MCPB uses a
  scoped Vekha key. The Claude plugin package includes the PNG icon field.
- **Gemini CLI:** use the native ZIP and sensitive Vekha key setting. Its
  extension schema has no icon property; supply the PNG separately to a listing
  form if accepted.
- **Gemini Apps:** no Gemini Apps package is included in this release. Use the
  shared listing only with a compatible MCP connection.
- **Qwen Code:** use the native ZIP and sensitive Vekha key setting. Its
  extension schema has no icon property; supply the PNG separately to a listing
  form if accepted.
- **Kimi Code and Kimi Work:** separate packages support public-place search
  and selected-trip access with a scoped Vekha key.
- **Grok Build:** use the Claude Code-compatible plugin package. It does not
  install into grok.com consumer chat.
- **Codex:** use the Windows package and enter a scoped key in its protected
  connection window.
- **Mistral Vibe and DeepSeek Harness:** this release includes public-place
  search packages. Other MCP clients need compatible transport and protected
  credential settings.

For every client, choose the actual service receiving trip data in Vekha and
grant only the required scopes. The interface name alone does not identify the
model provider. Installing a package does not create consent or approve a
recipient. Use each provider's own listing form and policies.
