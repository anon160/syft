import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import { DiscoveredServer } from './types.js';

export function escapeSql(str: string | null | undefined): string {
  if (str === null || str === undefined) return 'NULL';
  return `'${str.replace(/'/g, "''")}'`;
}

export function exportToJson(servers: DiscoveredServer[], filePath: string) {
  const dir = path.dirname(filePath);
  if (!fs.existsSync(dir)) fs.mkdirSync(dir, { recursive: true });
  fs.writeFileSync(filePath, JSON.stringify(servers, null, 2), 'utf-8');
  console.log(`✅ Saved ${servers.length} servers to JSON: ${filePath}`);
}

export function exportToSql(servers: DiscoveredServer[], filePath: string) {
  const dir = path.dirname(filePath);
  if (!fs.existsSync(dir)) fs.mkdirSync(dir, { recursive: true });

  const lines: string[] = [
    '-- Auto-generated MCP Seed SQL'
  ];

  for (const s of servers) {
    const serverId = crypto.randomUUID();
    lines.push(`
INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  ${escapeSql(serverId)},
  ${escapeSql(s.canonicalKey)},
  ${escapeSql(s.name)},
  ${escapeSql(s.description)},
  ${escapeSql(s.repoUrl)},
  ${escapeSql(s.homepageUrl)},
  ${escapeSql(s.packageRegistry)},
  ${escapeSql(s.packageName)},
  ${escapeSql(s.installCommand)},
  ${escapeSql(s.clientConfig)},
  ${escapeSql(s.transport)},
  ${escapeSql(s.remoteUrl)},
  ${s.stars || 0},
  ${s.forks || 0},
  ${s.openIssues || 0},
  ${escapeSql(s.lastPushedAt)},
  ${s.tokenCostEstimate || 0},
  'active',
  ${s.official ? 1 : 0},
  datetime('now')
)
ON CONFLICT(canonical_key) DO UPDATE SET
  name = excluded.name,
  description = excluded.description,
  repo_url = excluded.repo_url,
  package_registry = excluded.package_registry,
  install_command = excluded.install_command,
  client_config = excluded.client_config,
  stars = excluded.stars,
  last_pushed_at = excluded.last_pushed_at,
  token_cost_estimate = excluded.token_cost_estimate,
  official = excluded.official,
  updated_at = datetime('now');
    `.trim());

    for (const tool of s.tools) {
      const toolId = crypto.randomUUID();
      lines.push(`
INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  ${escapeSql(toolId)},
  (SELECT id FROM servers WHERE canonical_key = ${escapeSql(s.canonicalKey)}),
  ${escapeSql(tool.name)},
  ${escapeSql(tool.description)},
  ${tool.tokenCost || 0},
  'readme'
);
      `.trim());
    }
  }

  fs.writeFileSync(filePath, lines.join('\n\n'), 'utf-8');
  console.log(`✅ Saved ${servers.length} servers to SQL: ${filePath}`);
}

export async function syncToWorkerApi(
  servers: DiscoveredServer[],
  workerUrl: string,
  secret: string
): Promise<void> {
  console.log(`🚀 Syncing ${servers.length} servers to Worker at ${workerUrl}...`);

  const BATCH_SIZE = 25;
  let totalUploaded = 0;

  for (let i = 0; i < servers.length; i += BATCH_SIZE) {
    const chunk = servers.slice(i, i + BATCH_SIZE);
    const payload = {
      items: chunk.map(s => ({
        server: {
          id: crypto.randomUUID(),
          canonical_key: s.canonicalKey,
          name: s.name,
          description: s.description,
          repo_url: s.repoUrl,
          homepage_url: s.homepageUrl || null,
          package_registry: s.packageRegistry,
          package_name: s.packageName || null,
          install_command: s.installCommand || null,
          client_config: s.clientConfig || null,
          transport: s.transport,
          remote_url: s.remoteUrl || null,
          stars: s.stars,
          forks: s.forks,
          open_issues: s.openIssues,
          last_pushed_at: s.lastPushedAt || null,
          token_cost_estimate: s.tokenCostEstimate,
          status: 'active' as const,
          official: s.official ? 1 : 0
        },
        tools: s.tools.map(t => ({
          id: crypto.randomUUID(),
          name: t.name,
          description: t.description,
          input_schema: null,
          token_cost: t.tokenCost,
          extraction_method: 'readme' as const
        })),
        source: {
          kind: s.packageRegistry === 'npm' ? 'npm' : 'github',
          url: s.repoUrl
        }
      }))
    };

    try {
      const res = await fetch(`${workerUrl}/api/internal/sync`, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          Authorization: `Bearer ${secret}`
        },
        body: JSON.stringify(payload)
      });

      if (!res.ok) {
        const err = await res.text();
        console.error(`  Batch ${i / BATCH_SIZE + 1} failed: ${err}`);
      } else {
        const data: any = await res.json();
        totalUploaded += data.inserted || 0;
        console.log(`  Uploaded batch ${i / BATCH_SIZE + 1}: ${totalUploaded}/${servers.length} servers`);
      }
    } catch (err: any) {
      console.error(`  Network error on batch: ${err.message}`);
    }
  }

  console.log(`✨ Completed sync: ${totalUploaded} servers inserted/updated.`);
}
