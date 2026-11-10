import { Env, IngestServerPayload } from './types';
import { handleBatchSync } from './sync';

export async function runIncrementalCrawl(env: Env): Promise<{
  synced: number;
  message: string;
}> {
  // 1. Get last crawl timestamp
  const lastSyncMeta = await env.DB.prepare(
    "SELECT value FROM sync_meta WHERE key = 'last_github_crawl'"
  ).first<{ value: string }>();

  let sinceDate: string;
  if (lastSyncMeta?.value) {
    // Only use the date part YYYY-MM-DD
    sinceDate = lastSyncMeta.value.split('T')[0];
  } else {
    // Default to 1 day ago
    const yesterday = new Date(Date.now() - 24 * 60 * 60 * 1000);
    sinceDate = yesterday.toISOString().split('T')[0];
  }

  const query = `topic:mcp-server pushed:>${sinceDate}`;
  const url = `https://api.github.com/search/repositories?q=${encodeURIComponent(query)}&sort=updated&order=desc&per_page=30`;

  const headers: Record<string, string> = {
    'User-Agent': 'MCPSearchBot/1.0 (+https://mcp-search.dev/bot; contact: admin@mcp-search.dev)',
    Accept: 'application/vnd.github.v3+json'
  };

  if (env.GITHUB_TOKEN) {
    headers['Authorization'] = `Bearer ${env.GITHUB_TOKEN}`;
  }

  const res = await fetch(url, { headers });
  if (!res.ok) {
    const errorText = await res.text();
    return {
      synced: 0,
      message: `GitHub API error (${res.status}): ${errorText.slice(0, 150)}`
    };
  }

  const data: any = await res.json();
  const repos = data.items || [];
  if (repos.length === 0) {
    return { synced: 0, message: 'No new or updated repos found since ' + sinceDate };
  }

  const payloads: IngestServerPayload[] = repos.map((repo: any) => {
    const isOfficial = repo.owner?.login?.toLowerCase() === 'modelcontextprotocol';
    const lang = (repo.language || '').toLowerCase();
    
    let registry: 'npm' | 'pypi' | 'docker' | 'none' = 'none';
    let installCommand: string | null = null;
    let configSnippet: any = null;
    const serverName = repo.name.replace(/^(mcp-server-|mcp-)/i, '');

    if (lang === 'typescript' || lang === 'javascript') {
      registry = 'npm';
      installCommand = `npx -y ${repo.name}`;
      configSnippet = {
        mcpServers: {
          [serverName]: {
            command: 'npx',
            args: ['-y', repo.name]
          }
        }
      };
    } else if (lang === 'python') {
      registry = 'pypi';
      installCommand = `uvx ${repo.name}`;
      configSnippet = {
        mcpServers: {
          [serverName]: {
            command: 'uvx',
            args: [repo.name]
          }
        }
      };
    } else {
      configSnippet = {
        mcpServers: {
          [serverName]: {
            command: repo.name,
            args: []
          }
        }
      };
    }

    return {
      server: {
        id: crypto.randomUUID(),
        canonical_key: `github.com/${repo.full_name}`,
        name: repo.name,
        description: repo.description,
        repo_url: repo.html_url,
        homepage_url: repo.homepage || null,
        package_registry: registry,
        package_name: repo.name,
        install_command: installCommand,
        client_config: JSON.stringify(configSnippet, null, 2),
        transport: 'stdio',
        remote_url: null,
        stars: repo.stargazers_count || 0,
        forks: repo.forks_count || 0,
        open_issues: repo.open_issues_count || 0,
        last_pushed_at: repo.pushed_at,
        token_cost_estimate: 200, // baseline estimate
        status: 'active',
        official: isOfficial ? 1 : 0
      },
      source: {
        kind: 'github',
        url: repo.html_url
      }
    };
  });

  const syncResult = await handleBatchSync(env, payloads);

  // Update sync_meta with current timestamp
  const nowIso = new Date().toISOString();
  await env.DB.prepare(`
    INSERT INTO sync_meta (key, value, updated_at) 
    VALUES ('last_github_crawl', ?, datetime('now'))
    ON CONFLICT(key) DO UPDATE SET value = excluded.value, updated_at = datetime('now')
  `).bind(nowIso).run();

  return {
    synced: syncResult.inserted,
    message: `Synced ${syncResult.inserted} repositories from GitHub delta (since ${sinceDate}).`
  };
}
