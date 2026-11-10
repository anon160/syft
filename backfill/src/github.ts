import { DiscoveredServer } from './types.js';
import { parseToolsFromReadme, generateClientConfig } from './parser.js';

const GITHUB_API_URL = 'https://api.github.com';

function getHeaders(): Record<string, string> {
  const headers: Record<string, string> = {
    'User-Agent': 'MCPSearchBot/1.0 (+https://mcp-search.dev/bot)',
    Accept: 'application/vnd.github.v3+json'
  };
  const token = process.env.GITHUB_TOKEN;
  if (token) {
    headers['Authorization'] = `Bearer ${token}`;
  }
  return headers;
}

// Special unpacking for known monorepos (like Anthropic's official servers repo)
const OFFICIAL_SERVERS = [
  { name: 'postgres', subpath: 'src/postgres', pkg: '@modelcontextprotocol/server-postgres', desc: 'Read-only queries, schema inspection, and data exploration for PostgreSQL databases' },
  { name: 'sqlite', subpath: 'src/sqlite', pkg: '@modelcontextprotocol/server-sqlite', desc: 'Query and manipulate local SQLite databases and schemas' },
  { name: 'filesystem', subpath: 'src/filesystem', pkg: '@modelcontextprotocol/server-filesystem', desc: 'Secure local file operations within configured directories' },
  { name: 'github', subpath: 'src/github', pkg: '@modelcontextprotocol/server-github', desc: 'GitHub API integration for repos, issues, pull requests, and code searches' },
  { name: 'git', subpath: 'src/git', pkg: '@modelcontextprotocol/server-git', desc: 'Read, search, and manipulate local Git repositories and commit logs' },
  { name: 'gitlab', subpath: 'src/gitlab', pkg: '@modelcontextprotocol/server-gitlab', desc: 'GitLab API integration for project management, issues, and merge requests' },
  { name: 'slack', subpath: 'src/slack', pkg: '@modelcontextprotocol/server-slack', desc: 'Interact with Slack channels, messages, and threads' },
  { name: 'brave-search', subpath: 'src/brave-search', pkg: '@modelcontextprotocol/server-brave-search', desc: 'Web and local search capabilities using the Brave Search API' },
  { name: 'fetch', subpath: 'src/fetch', pkg: '@modelcontextprotocol/server-fetch', desc: 'Efficient web page fetching and HTML-to-markdown conversion for agents' },
  { name: 'puppeteer', subpath: 'src/puppeteer', pkg: '@modelcontextprotocol/server-puppeteer', desc: 'Browser automation, screenshot capturing, and JavaScript execution via Puppeteer' },
  { name: 'sentry', subpath: 'src/sentry', pkg: '@modelcontextprotocol/server-sentry', desc: 'Retrieve issues and error telemetry from Sentry.io' },
  { name: 'google-maps', subpath: 'src/google-maps', pkg: '@modelcontextprotocol/server-google-maps', desc: 'Geocoding, route directions, and local place searches via Google Maps API' },
  { name: 'memory', subpath: 'src/memory', pkg: '@modelcontextprotocol/server-memory', desc: 'Knowledge graph-based persistent memory for LLM context retention' },
  { name: 'sequential-thinking', subpath: 'src/sequential-thinking', pkg: '@modelcontextprotocol/server-sequential-thinking', desc: 'Dynamic step-by-step problem solving and reasoning tool for complex tasks' },
  { name: 'everart', subpath: 'src/everart', pkg: '@modelcontextprotocol/server-everart', desc: 'AI image generation and manipulation using EverArt API' }
];

export async function crawlOfficialMonorepo(): Promise<DiscoveredServer[]> {
  console.log('📦 Unpacking official @modelcontextprotocol/servers monorepo...');
  const servers: DiscoveredServer[] = [];

  for (const s of OFFICIAL_SERVERS) {
    const config = generateClientConfig(s.name, 'npm', s.pkg);
    servers.push({
      canonicalKey: `github.com/modelcontextprotocol/servers#${s.subpath}`,
      name: `MCP Server: ${s.name}`,
      description: s.desc,
      repoUrl: `https://github.com/modelcontextprotocol/servers/tree/main/${s.subpath}`,
      homepageUrl: 'https://modelcontextprotocol.io',
      packageRegistry: 'npm',
      packageName: s.pkg,
      installCommand: `npx -y ${s.pkg}`,
      clientConfig: config,
      transport: 'stdio',
      stars: 45000,
      forks: 4200,
      openIssues: 120,
      lastPushedAt: new Date().toISOString(),
      tokenCostEstimate: 180,
      official: true,
      tools: [
        { name: `${s.name}_primary_tool`, description: s.desc, tokenCost: 150 }
      ]
    });
  }

  return servers;
}

export async function crawlGitHubRepositories(maxPages: number = 3): Promise<DiscoveredServer[]> {
  console.log('🔍 Crawling GitHub for topic:mcp-server...');
  const servers: DiscoveredServer[] = [];
  const seenRepos = new Set<string>();

  for (let page = 1; page <= maxPages; page++) {
    const url = `${GITHUB_API_URL}/search/repositories?q=topic:mcp-server&sort=stars&order=desc&per_page=30&page=${page}`;
    try {
      const res = await fetch(url, { headers: getHeaders() });
      if (!res.ok) {
        console.warn(`GitHub API request failed with status ${res.status}: ${res.statusText}`);
        break;
      }

      const data: any = await res.json();
      const items = data.items || [];
      if (items.length === 0) break;

      for (const repo of items) {
        if (seenRepos.has(repo.full_name)) continue;
        seenRepos.add(repo.full_name);

        // Skip the official monorepo as it is handled separately
        if (repo.full_name.toLowerCase() === 'modelcontextprotocol/servers') {
          continue;
        }

        const lang = (repo.language || '').toLowerCase();
        let registry: 'npm' | 'pypi' | 'docker' | 'none' = 'none';
        let installCommand: string | undefined = undefined;
        let pkgName = repo.name;

        if (lang === 'typescript' || lang === 'javascript') {
          registry = 'npm';
          installCommand = `npx -y ${repo.name}`;
        } else if (lang === 'python') {
          registry = 'pypi';
          installCommand = `uvx ${repo.name}`;
        }

        const clientConfig = generateClientConfig(repo.name, registry, pkgName);

        // Fetch README to extract tools
        let readmeContent = '';
        try {
          const rawReadmeUrl = `https://raw.githubusercontent.com/${repo.full_name}/${repo.default_branch || 'main'}/README.md`;
          const rRes = await fetch(rawReadmeUrl);
          if (rRes.ok) {
            readmeContent = await rRes.text();
          }
        } catch {
          // Ignore README fetch failure
        }

        const tools = parseToolsFromReadme(readmeContent);
        const totalToolTokens = tools.reduce((acc, t) => acc + t.tokenCost, 0);

        servers.push({
          canonicalKey: `github.com/${repo.full_name}`,
          name: repo.name,
          description: repo.description || `Model Context Protocol server for ${repo.name}`,
          repoUrl: repo.html_url,
          homepageUrl: repo.homepage || undefined,
          packageRegistry: registry,
          packageName: pkgName,
          installCommand,
          clientConfig,
          transport: 'stdio',
          stars: repo.stargazers_count || 0,
          forks: repo.forks_count || 0,
          openIssues: repo.open_issues_count || 0,
          lastPushedAt: repo.pushed_at,
          tokenCostEstimate: totalToolTokens > 0 ? totalToolTokens : 160,
          official: repo.owner?.login?.toLowerCase() === 'modelcontextprotocol',
          tools
        });
      }

      console.log(`  Fetched page ${page}: total accumulated = ${servers.length}`);
    } catch (err: any) {
      console.error(`Error fetching GitHub page ${page}:`, err.message);
      break;
    }
  }

  return servers;
}
