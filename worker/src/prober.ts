/**
 * Harmless Remote Endpoint & Protocol Prober for MCP Servers
 * Performs convention-based discovery (/.well-known/mcp.json) and protocol verification
 * without ever executing tools or modifying remote server state.
 */

export interface ProbeResult {
  url: string;
  status: 'ok' | 'auth_required' | 'unreachable' | 'protocol_error';
  handshakeMs?: number;
  listToolsMs?: number;
  serverInfo?: {
    name?: string;
    version?: string;
    protocolVersion?: string;
  };
  toolsCount?: number;
  tools?: Array<{
    name: string;
    description?: string;
    tokenCost: number;
    inputSchema?: any;
  }>;
  discoveredVia?: string;
  error?: string;
}

const PROBE_USER_AGENT = 'SyftBot/1.0 (+https://syft.spectrust-mcp.workers.dev/bot; contact: admin@syft.dev)';

function estimateToolTokens(name: string, description?: string, schema?: any): number {
  const base = 50;
  const descTokens = Math.ceil((description || '').length / 3.5);
  const schemaTokens = schema ? Math.ceil(JSON.stringify(schema).length / 3.5) : 0;
  return base + descTokens + schemaTokens;
}

/**
 * Attempts convention-based probing on a candidate domain for /.well-known/mcp.json
 */
export async function probeWellKnown(rawTarget: string): Promise<ProbeResult | null> {
  let baseUrl = rawTarget.trim();
  if (!baseUrl.startsWith('http://') && !baseUrl.startsWith('https://')) {
    baseUrl = `https://${baseUrl}`;
  }
  // Strip trailing slashes
  baseUrl = baseUrl.replace(/\/+$/, '');

  const wellKnownPaths = [
    '/.well-known/mcp.json',
    '/.well-known/mcp-server',
    '/.well-known/mcp/server-card.json',
    '/mcp',
    '/sse'
  ];

  for (const path of wellKnownPaths) {
    const targetUrl = `${baseUrl}${path}`;
    try {
      const res = await fetch(targetUrl, {
        method: 'GET',
        headers: {
          'User-Agent': PROBE_USER_AGENT,
          Accept: 'application/json, text/event-stream, */*'
        },
        signal: AbortSignal.timeout(3000)
      });

      if (res.status === 401 || res.status === 403) {
        return {
          url: targetUrl,
          status: 'auth_required',
          discoveredVia: path,
          error: `HTTP ${res.status} (Authentication required to list tools)`
        };
      }

      if (res.ok) {
        const contentType = res.headers.get('content-type') || '';
        if (contentType.includes('application/json')) {
          const data: any = await res.json();
          // Check if it's an MCP server card or endpoint manifest
          if (data.mcpServers || data.serverInfo || data.capabilities || data.tools) {
            return {
              url: targetUrl,
              status: 'ok',
              discoveredVia: path,
              serverInfo: data.serverInfo || { name: data.name, version: data.version },
              toolsCount: (data.tools || []).length
            };
          }
        }
      }
    } catch {
      // Continue to next convention path
    }
  }

  return null;
}

/**
 * Performs protocol-correct harmless handshake against an active MCP remote endpoint.
 * Only sends 'initialize' and 'tools/list'. Never executes tools.
 */
export async function probeRemoteEndpoint(endpointUrl: string): Promise<ProbeResult> {
  const startTime = Date.now();

  try {
    // 1. Send JSON-RPC initialize
    const initRes = await fetch(endpointUrl, {
      method: 'POST',
      headers: {
        'User-Agent': PROBE_USER_AGENT,
        'Content-Type': 'application/json',
        Accept: 'application/json'
      },
      body: JSON.stringify({
        jsonrpc: '2.0',
        id: 1,
        method: 'initialize',
        params: {
          protocolVersion: '2024-11-05',
          capabilities: {},
          clientInfo: {
            name: 'SyftProber',
            version: '1.0.0'
          }
        }
      }),
      signal: AbortSignal.timeout(4000)
    });

    const handshakeMs = Date.now() - startTime;

    if (initRes.status === 401 || initRes.status === 403) {
      return {
        url: endpointUrl,
        status: 'auth_required',
        handshakeMs,
        error: `Endpoint alive but protected (HTTP ${initRes.status})`
      };
    }

    if (!initRes.ok) {
      return {
        url: endpointUrl,
        status: 'unreachable',
        handshakeMs,
        error: `HTTP ${initRes.status} on initialize`
      };
    }

    const initData: any = await initRes.json();
    if (initData.error) {
      return {
        url: endpointUrl,
        status: 'protocol_error',
        handshakeMs,
        error: initData.error.message || 'JSON-RPC initialization error'
      };
    }

    const serverInfo = initData.result?.serverInfo || {};
    const protocolVersion = initData.result?.protocolVersion;

    // 2. Send tools/list to safely enumerate tool capabilities
    const listStartTime = Date.now();
    const listRes = await fetch(endpointUrl, {
      method: 'POST',
      headers: {
        'User-Agent': PROBE_USER_AGENT,
        'Content-Type': 'application/json',
        Accept: 'application/json'
      },
      body: JSON.stringify({
        jsonrpc: '2.0',
        id: 2,
        method: 'tools/list'
      }),
      signal: AbortSignal.timeout(4000)
    });

    const listToolsMs = Date.now() - listStartTime;

    if (!listRes.ok) {
      return {
        url: endpointUrl,
        status: 'ok',
        handshakeMs,
        listToolsMs,
        serverInfo: { ...serverInfo, protocolVersion },
        toolsCount: 0,
        tools: []
      };
    }

    const listData: any = await listRes.json();
    const rawTools = listData.result?.tools || [];

    const extractedTools = rawTools.map((t: any) => ({
      name: t.name,
      description: t.description,
      inputSchema: t.inputSchema,
      tokenCost: estimateToolTokens(t.name, t.description, t.inputSchema)
    }));

    return {
      url: endpointUrl,
      status: 'ok',
      handshakeMs,
      listToolsMs,
      serverInfo: {
        ...serverInfo,
        protocolVersion
      },
      toolsCount: extractedTools.length,
      tools: extractedTools
    };
  } catch (err: any) {
    const isTimeout = err.name === 'TimeoutError' || err.message?.includes('timeout');
    return {
      url: endpointUrl,
      status: 'unreachable',
      handshakeMs: Date.now() - startTime,
      error: isTimeout ? 'Connection timed out (4s deadline)' : err.message
    };
  }
}
