export const name = 'vekha-mcp';
export const inject = ['mcpManager'];

export function apply(ctx) {
  ctx.effect(() => ctx.mcpManager.register('vekha', {
    transport: 'streamable-http',
    url: 'https://vekha.synapsea.agency/api/v1/ai/mcp',
    headers: { Authorization: 'Bearer ${credential:VEKHA_DEEPSEEK_KEY}' },
  }));
}
