import { Env, ServerRecord, ToolRecord, SearchQuery } from './types';

export function sanitizeFtsQuery(q: string): string {
  // Strip characters that break SQLite FTS5 syntax
  const cleaned = q.replace(/['"“”*^:()\-+]/g, ' ').trim();
  if (!cleaned) return '';
  // Tokenize words and append '*' for prefix search on the last word
  const words = cleaned.split(/\s+/).filter(w => w.length > 0);
  if (words.length === 0) return '';
  return words.map((w, i) => (i === words.length - 1 ? `${w}*` : w)).join(' ');
}

export async function searchServers(
  env: Env,
  params: SearchQuery
): Promise<{
  servers: Array<ServerRecord & { tools_count: number }>;
  total: number;
  page: number;
  limit: number;
  totalPages: number;
}> {
  const limit = Math.min(Math.max(params.limit || 20, 1), 100);
  const page = Math.max(params.page || 1, 1);
  const offset = (page - 1) * limit;

  const conditions: string[] = ["status != 'flagged'"];
  const bindings: any[] = [];

  const rawQuery = (params.q || '').trim();
  const ftsQuery = sanitizeFtsQuery(rawQuery);

  let fromClause = 'FROM servers s';
  let selectRank = '0 as score';

  if (ftsQuery) {
    fromClause = `
      FROM servers_fts fts
      JOIN servers s ON s.rowid = fts.rowid
    `;
    conditions.push('servers_fts MATCH ?');
    bindings.push(ftsQuery);
    selectRank = 'bm25(servers_fts) as score';
  }

  if (params.registry && params.registry !== 'all') {
    conditions.push('s.package_registry = ?');
    bindings.push(params.registry);
  }

  if (params.official === 'true') {
    conditions.push('s.official = 1');
  }

  if (params.max_token_cost && params.max_token_cost > 0) {
    conditions.push('s.token_cost_estimate <= ?');
    bindings.push(params.max_token_cost);
  }

  const whereClause = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : '';

  // Count total matching
  const countSql = `SELECT COUNT(*) as total ${fromClause} ${whereClause}`;
  const countResult = await env.DB.prepare(countSql).bind(...bindings).first<{ total: number }>();
  const total = countResult?.total || 0;

  // Sorting
  let orderBy = 'ORDER BY s.stars DESC, s.last_pushed_at DESC';
  if (ftsQuery && (!params.sort || params.sort === 'relevance')) {
    // Official packages and high-star packages get boosted in relevance
    orderBy = 'ORDER BY s.official DESC, score ASC, s.stars DESC';
  } else if (params.sort === 'stars') {
    orderBy = 'ORDER BY s.stars DESC';
  } else if (params.sort === 'updated') {
    orderBy = 'ORDER BY s.last_pushed_at DESC';
  } else if (params.sort === 'token_cost') {
    orderBy = 'ORDER BY s.token_cost_estimate ASC';
  }

  const dataSql = `
    SELECT 
      s.*,
      ${selectRank},
      (SELECT COUNT(*) FROM tools t WHERE t.server_id = s.id) as tools_count
    ${fromClause}
    ${whereClause}
    ${orderBy}
    LIMIT ? OFFSET ?
  `;

  const rowsResult = await env.DB.prepare(dataSql)
    .bind(...bindings, limit, offset)
    .all<ServerRecord & { tools_count: number }>();

  return {
    servers: rowsResult.results || [],
    total,
    page,
    limit,
    totalPages: Math.ceil(total / limit)
  };
}

export async function getServerWithTools(
  env: Env,
  id: string
): Promise<{ server: ServerRecord; tools: ToolRecord[] } | null> {
  const server = await env.DB.prepare('SELECT * FROM servers WHERE id = ?').bind(id).first<ServerRecord>();
  if (!server) return null;

  const toolsResult = await env.DB.prepare(
    'SELECT * FROM tools WHERE server_id = ? ORDER BY name ASC'
  ).bind(id).all<ToolRecord>();

  return {
    server,
    tools: toolsResult.results || []
  };
}

export async function getStats(env: Env) {
  const totalServers = await env.DB.prepare('SELECT COUNT(*) as c FROM servers').first<{ c: number }>();
  const totalTools = await env.DB.prepare('SELECT COUNT(*) as c FROM tools').first<{ c: number }>();
  const totalStars = await env.DB.prepare('SELECT SUM(stars) as s FROM servers').first<{ s: number }>();
  const lastSync = await env.DB.prepare("SELECT value FROM sync_meta WHERE key = 'last_github_crawl'").first<{ value: string }>();

  const registries = await env.DB.prepare(`
    SELECT package_registry, COUNT(*) as count 
    FROM servers 
    GROUP BY package_registry 
    ORDER BY count DESC
  `).all<{ package_registry: string; count: number }>();

  return {
    total_servers: totalServers?.c || 0,
    total_tools: totalTools?.c || 0,
    total_stars: totalStars?.s || 0,
    last_sync: lastSync?.value || null,
    registries: registries.results || []
  };
}
