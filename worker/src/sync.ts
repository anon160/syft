import { Env, IngestServerPayload } from './types';
import { scanContentForThreats } from './security';

export async function handleBatchSync(
  env: Env,
  items: IngestServerPayload[]
): Promise<{ success: boolean; inserted: number; errors: string[] }> {
  if (!items || !Array.isArray(items) || items.length === 0) {
    return { success: true, inserted: 0, errors: [] };
  }

  const errors: string[] = [];
  let inserted = 0;

  // Process in chunks of 20 to keep SQL statements within D1 batch limits
  const CHUNK_SIZE = 20;
  for (let i = 0; i < items.length; i += CHUNK_SIZE) {
    const chunk = items.slice(i, i + CHUNK_SIZE);
    const statements: D1PreparedStatement[] = [];

    for (const item of chunk) {
      const s = item.server;
      if (!s.canonical_key || !s.name) {
        errors.push(`Skipping item without canonical_key or name: ${JSON.stringify(s)}`);
        continue;
      }

      const id = s.id || crypto.randomUUID();

      // Security & Anti-Prompt-Injection Scanner
      const securityScan = scanContentForThreats(s.description);
      const isSafe = securityScan.isSafe;
      const cleanDescription = securityScan.sanitizedText;
      const finalStatus = !isSafe ? 'flagged' : (s.status || 'active');

      if (!isSafe) {
        errors.push(`Flagged malicious/injection content for ${s.canonical_key}: ${securityScan.flags.join(', ')}`);
      }

      // Upsert server statement
      const upsertServerStmt = env.DB.prepare(`
        INSERT INTO servers (
          id, canonical_key, name, description, repo_url, homepage_url,
          package_registry, package_name, install_command, client_config,
          transport, remote_url, stars, forks, open_issues, last_pushed_at,
          token_cost_estimate, status, official, updated_at
        ) VALUES (
          ?, ?, ?, ?, ?, ?,
          ?, ?, ?, ?,
          ?, ?, ?, ?, ?, ?,
          ?, ?, ?, datetime('now')
        )
        ON CONFLICT(canonical_key) DO UPDATE SET
          name = excluded.name,
          description = coalesce(excluded.description, servers.description),
          repo_url = coalesce(excluded.repo_url, servers.repo_url),
          homepage_url = coalesce(excluded.homepage_url, servers.homepage_url),
          package_registry = excluded.package_registry,
          package_name = coalesce(excluded.package_name, servers.package_name),
          install_command = coalesce(excluded.install_command, servers.install_command),
          client_config = coalesce(excluded.client_config, servers.client_config),
          transport = excluded.transport,
          remote_url = coalesce(excluded.remote_url, servers.remote_url),
          stars = excluded.stars,
          forks = excluded.forks,
          open_issues = excluded.open_issues,
          last_pushed_at = excluded.last_pushed_at,
          token_cost_estimate = excluded.token_cost_estimate,
          status = excluded.status,
          official = excluded.official,
          updated_at = datetime('now')
      `).bind(
        id,
        s.canonical_key,
        s.name,
        cleanDescription || null,
        s.repo_url || null,
        s.homepage_url || null,
        s.package_registry || 'none',
        s.package_name || null,
        s.install_command || null,
        s.client_config || null,
        s.transport || 'stdio',
        s.remote_url || null,
        s.stars || 0,
        s.forks || 0,
        s.open_issues || 0,
        s.last_pushed_at || null,
        s.token_cost_estimate || 0,
        finalStatus,
        s.official ? 1 : 0
      );

      statements.push(upsertServerStmt);

      // Handle tools if provided
      if (item.tools && item.tools.length > 0) {
        // Clear previous tools for this server ID (or subquery canonical_key)
        const deleteToolsStmt = env.DB.prepare(`
          DELETE FROM tools WHERE server_id IN (
            SELECT id FROM servers WHERE canonical_key = ?
          )
        `).bind(s.canonical_key);
        statements.push(deleteToolsStmt);

        for (const t of item.tools) {
          const toolId = t.id || crypto.randomUUID();
          const insertToolStmt = env.DB.prepare(`
            INSERT INTO tools (
              id, server_id, name, description, input_schema, token_cost, extraction_method
            ) VALUES (
              ?, (SELECT id FROM servers WHERE canonical_key = ?), ?, ?, ?, ?, ?
            )
          `).bind(
            toolId,
            s.canonical_key,
            t.name,
            t.description || null,
            t.input_schema || null,
            t.token_cost || 0,
            t.extraction_method || 'readme'
          );
          statements.push(insertToolStmt);
        }
      }

      // Handle source provenance if provided
      if (item.source) {
        const sourceId = crypto.randomUUID();
        const insertSourceStmt = env.DB.prepare(`
          INSERT INTO sources (id, server_id, kind, url, content_hash)
          VALUES (?, (SELECT id FROM servers WHERE canonical_key = ?), ?, ?, ?)
        `).bind(
          sourceId,
          s.canonical_key,
          item.source.kind,
          item.source.url,
          item.source.content_hash || null
        );
        statements.push(insertSourceStmt);
      }

      inserted++;
    }

    if (statements.length > 0) {
      try {
        await env.DB.batch(statements);
      } catch (err: any) {
        errors.push(`D1 Batch execution failed for chunk: ${err.message}`);
      }
    }
  }

  return {
    success: errors.length === 0,
    inserted,
    errors
  };
}
