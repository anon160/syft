import { Hono } from 'hono';
import { cors } from 'hono/cors';
import { Env, IngestServerPayload } from './types';
import { searchServers, getServerWithTools, getStats } from './search';
import { handleBatchSync } from './sync';
import { runIncrementalCrawl } from './cron';
import { handleMcpRpc } from './mcp';
import { guardToolCall, StandardContracts } from './guard';

const app = new Hono<{ Bindings: Env }>();

// Enable CORS for frontend and tools
app.use('*', cors({
  origin: '*',
  allowMethods: ['GET', 'POST', 'OPTIONS'],
  allowHeaders: ['Content-Type', 'Authorization']
}));

// API Info Endpoint
app.get('/api/info', (c) => {
  return c.json({
    service: 'Syft — MCP Search Engine API',
    version: '1.0.0',
    description: 'High-performance index and discovery engine for Model Context Protocol servers',
    endpoints: {
      search: '/api/search?q={query}&registry={npm|pypi|all}&sort={relevance|stars|updated|token_cost}',
      server_details: '/api/servers/:id',
      stats: '/api/stats',
      mcp_rpc: '/mcp'
    }
  });
});

// Search API Endpoint
app.get('/api/search', async (c) => {
  const q = c.req.query('q');
  const registry = c.req.query('registry');
  const official = c.req.query('official');
  const sort = c.req.query('sort') as any;
  const max_token_cost = c.req.query('max_token_cost') ? Number(c.req.query('max_token_cost')) : undefined;
  const page = c.req.query('page') ? Number(c.req.query('page')) : 1;
  const limit = c.req.query('limit') ? Number(c.req.query('limit')) : 20;

  try {
    const results = await searchServers(c.env, {
      q,
      registry,
      official,
      sort,
      max_token_cost,
      page,
      limit
    });
    return c.json(results);
  } catch (err: any) {
    return c.json({ error: err.message }, 500);
  }
});

// Server Detail Endpoint
app.get('/api/servers/:id', async (c) => {
  const id = c.req.param('id');
  const result = await getServerWithTools(c.env, id);
  if (!result) {
    return c.json({ error: 'Server not found' }, 404);
  }
  return c.json(result);
});

// Stats Endpoint
app.get('/api/stats', async (c) => {
  try {
    const stats = await getStats(c.env);
    return c.json(stats);
  } catch (err: any) {
    return c.json({ error: err.message }, 500);
  }
});

// Self-Healing Tool Guard Endpoint (Powered by Rez.js WASM Engine)
app.post('/api/heal', async (c) => {
  try {
    const body = await c.req.json<{
      source: string;
      payload: any;
    }>();

    if (!body || !body.source || body.payload === undefined) {
      return c.json({ error: 'Missing "source" or "payload" in request body' }, 400);
    }

    const result = await guardToolCall(c.env, {
      source: body.source,
      payload: body.payload
    });

    return c.json(result);
  } catch (err: any) {
    return c.json({ error: err.message }, 500);
  }
});

// Batch Sync Endpoint (Private, secured with Bearer token)
app.post('/api/internal/sync', async (c) => {
  const authHeader = c.req.header('Authorization');
  const secret = c.env.SYNC_SECRET || 'mcp-dev-secret-change-in-production';

  if (!authHeader || authHeader !== `Bearer ${secret}`) {
    return c.json({ error: 'Unauthorized: Invalid or missing sync token' }, 401);
  }

  try {
    const body = await c.req.json<{ items: IngestServerPayload[] }>();
    if (!body || !body.items) {
      return c.json({ error: 'Missing "items" array in request body' }, 400);
    }
    const result = await handleBatchSync(c.env, body.items);
    return c.json(result);
  } catch (err: any) {
    return c.json({ error: err.message }, 500);
  }
});

// Manual Cron Trigger for testing (Private, secured with Bearer token)
app.post('/api/cron/trigger', async (c) => {
  const authHeader = c.req.header('Authorization');
  const secret = c.env.SYNC_SECRET || 'mcp-dev-secret-change-in-production';

  if (!authHeader || authHeader !== `Bearer ${secret}`) {
    return c.json({ error: 'Unauthorized' }, 401);
  }

  try {
    const result = await runIncrementalCrawl(c.env);
    return c.json(result);
  } catch (err: any) {
    return c.json({ error: err.message }, 500);
  }
});

// MCP JSON-RPC Endpoint (for AI Agents)
app.post('/mcp', async (c) => {
  try {
    const body = await c.req.json();
    const response = await handleMcpRpc(c.env, body);
    return c.json(response);
  } catch (err: any) {
    return c.json({ jsonrpc: '2.0', error: { code: -32700, message: 'Parse error' } }, 400);
  }
});

// Fallback to static assets (frontend) if ASSETS binding is present
app.get('*', async (c) => {
  if (c.env.ASSETS) {
    return c.env.ASSETS.fetch(c.req.raw);
  }
  return c.text('Not found', 404);
});

// Export Worker standard fetch & scheduled handlers
export default {
  fetch: app.fetch,
  async scheduled(event: ScheduledEvent, env: Env, ctx: ExecutionContext) {
    ctx.waitUntil(runIncrementalCrawl(env));
  }
};
