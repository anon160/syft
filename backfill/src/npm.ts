import { DiscoveredServer } from './types.js';
import { generateClientConfig, estimateTokenCost } from './parser.js';

const NPM_SEARCH_URL = 'https://registry.npmjs.org/-/v1/search';

export async function crawlNpmRegistry(limit: number = 50): Promise<DiscoveredServer[]> {
  console.log('📦 Crawling npm registry for keywords:mcp-server...');
  const servers: DiscoveredServer[] = [];

  const url = `${NPM_SEARCH_URL}?text=keywords:mcp-server&size=${limit}`;
  try {
    const res = await fetch(url);
    if (!res.ok) {
      console.warn(`npm search failed with status ${res.status}`);
      return [];
    }

    const data: any = await res.json();
    const objects = data.objects || [];

    for (const obj of objects) {
      const pkg = obj.package;
      if (!pkg || !pkg.name) continue;

      const isOfficial = pkg.name.startsWith('@modelcontextprotocol/');
      const repoUrl = pkg.links?.repository || `https://www.npmjs.com/package/${pkg.name}`;

      const clientConfig = generateClientConfig(pkg.name, 'npm', pkg.name);

      servers.push({
        canonicalKey: `pkg:npm/${pkg.name}`,
        name: pkg.name,
        description: pkg.description || `MCP server package on npm: ${pkg.name}`,
        repoUrl: repoUrl,
        homepageUrl: pkg.links?.homepage || `https://www.npmjs.com/package/${pkg.name}`,
        packageRegistry: 'npm',
        packageName: pkg.name,
        installCommand: `npx -y ${pkg.name}`,
        clientConfig,
        transport: 'stdio',
        stars: Math.floor((obj.score?.detail?.popularity || 0) * 1000),
        forks: 0,
        openIssues: 0,
        lastPushedAt: pkg.date,
        tokenCostEstimate: 180,
        official: isOfficial,
        tools: [
          {
            name: `${pkg.name.replace(/[^a-zA-Z0-9_]/g, '_')}_tool`,
            description: pkg.description || 'Primary tool provided by package',
            tokenCost: estimateTokenCost(pkg.name, pkg.description || '')
          }
        ]
      });
    }

    console.log(`  Discovered ${servers.length} packages from npm.`);
  } catch (err: any) {
    console.error('Error crawling npm:', err.message);
  }

  return servers;
}
