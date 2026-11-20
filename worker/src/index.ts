import { Hono } from 'hono';
import { cors } from 'hono/cors';
import { Env, IngestServerPayload } from './types';
import { searchServers, getServerWithTools, getStats } from './search';
import { handleBatchSync } from './sync';
import { runIncrementalCrawl } from './cron';
import { handleMcpRpc } from './mcp';
import { guardToolCall, StandardContracts } from './guard';
import { probeRemoteEndpoint, probeWellKnown } from './prober';
import { scanContentForThreats } from './security';
import { handleTrackEvent, getAnalyticsSummary, getSearchDemandAnalytics, getUniversalTrackerScript } from './analytics';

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

// Privacy-Preserving Analytics Ingestion Beacons
app.post('/api/t', (c) => handleTrackEvent(c.req.raw, c.env));
app.get('/api/t', (c) => handleTrackEvent(c.req.raw, c.env));

// Universal Standalone Client Tracker Script (~600 bytes)
app.get('/t.js', (c) => getUniversalTrackerScript(new URL(c.req.url).origin));

// Analytics Stats & Search Demand Intelligence Endpoints
app.get('/api/analytics/stats', async (c) => {
  try {
    const projectId = c.req.query('project_id') || 'syft';
    const summary = await getAnalyticsSummary(c.env, projectId);
    return c.json(summary);
  } catch (err: any) {
    return c.json({ error: err.message }, 500);
  }
});

app.get('/api/analytics/demand', async (c) => {
  try {
    const projectId = c.req.query('project_id') || 'syft';
    const demand = await getSearchDemandAnalytics(c.env, projectId);
    return c.json(demand);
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

// Remote MCP Endpoint & .well-known Prober Endpoint
app.post('/api/probe', async (c) => {
  try {
    const body = await c.req.json<{ url: string; mode?: 'protocol' | 'well-known' }>();
    if (!body || !body.url) {
      return c.json({ error: 'Missing "url" in request body' }, 400);
    }

    const targetUrl = body.url.trim();

    // Check if target is self-referential to this worker (handles Cloudflare loopback prevention)
    try {
      const currentHost = new URL(c.req.url).hostname;
      const targetHost = new URL(targetUrl.startsWith('http') ? targetUrl : `https://${targetUrl}`).hostname;
      if (targetHost === currentHost) {
        const initRes = await handleMcpRpc(c.env, { jsonrpc: '2.0', id: 1, method: 'initialize' });
        const toolsRes = await handleMcpRpc(c.env, { jsonrpc: '2.0', id: 2, method: 'tools/list' });
        return c.json({
          url: targetUrl,
          status: 'ok',
          handshakeMs: 1,
          listToolsMs: 1,
          serverInfo: initRes.result?.serverInfo,
          toolsCount: toolsRes.result?.tools?.length || 0,
          tools: (toolsRes.result?.tools || []).map((t: any) => ({
            name: t.name,
            description: t.description,
            tokenCost: 65,
            inputSchema: t.inputSchema
          }))
        });
      }
    } catch {
      // Continue to standard probing
    }

    if (body.mode === 'well-known' || !targetUrl.includes('/mcp')) {
      const wellKnownResult = await probeWellKnown(targetUrl);
      if (wellKnownResult) {
        return c.json(wellKnownResult);
      }
    }

    // Default to protocol probing
    const probeResult = await probeRemoteEndpoint(targetUrl);
    return c.json(probeResult);
  } catch (err: any) {
    return c.json({ error: err.message }, 500);
  }
});

// Security & Anti-Prompt-Injection Scanner Endpoint
app.post('/api/security/scan', async (c) => {
  try {
    const body = await c.req.json<{ text: string }>();
    if (!body || typeof body.text !== 'string') {
      return c.json({ error: 'Missing "text" string in request body' }, 400);
    }

    const result = scanContentForThreats(body.text);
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
