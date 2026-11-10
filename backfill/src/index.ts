import { crawlOfficialMonorepo, crawlGitHubRepositories } from './github.js';
import { crawlNpmRegistry } from './npm.js';
import { exportToJson, exportToSql, syncToWorkerApi } from './exporter.js';
import { DiscoveredServer } from './types.js';

async function main() {
  console.log('====================================================');
  console.log('🌐 MCP Search Engine: Local Harvester & Seeder');
  console.log('====================================================\n');

  const args = process.argv.slice(2);
  const getArg = (key: string, defaultValue: string): string => {
    const found = args.find(a => a.startsWith(`--${key}=`));
    return found ? found.split('=')[1] : defaultValue;
  };
  const hasFlag = (key: string): boolean => args.includes(`--${key}`);

  const maxPages = parseInt(getArg('pages', '2'), 10);
  const shouldSync = hasFlag('sync');
  const workerUrl = getArg('worker-url', process.env.WORKER_URL || 'http://localhost:8787');
  const syncSecret = getArg('secret', process.env.SYNC_SECRET || 'mcp-dev-secret-change-in-production');
  const jsonPath = getArg('out-json', './data/seed.json');
  const sqlPath = getArg('out-sql', './data/seed.sql');

  // 1. Unpack official servers monorepo
  const officialServers = await crawlOfficialMonorepo();

  // 2. Crawl GitHub top MCP servers
  const githubServers = await crawlGitHubRepositories(maxPages);

  // 3. Crawl npm registry
  const npmServers = await crawlNpmRegistry(50);

  // Deduplicate by canonicalKey
  const serverMap = new Map<string, DiscoveredServer>();
  for (const s of [...officialServers, ...githubServers, ...npmServers]) {
    if (!serverMap.has(s.canonicalKey)) {
      serverMap.set(s.canonicalKey, s);
    } else {
      // Merge tools or higher star count if already present
      const existing = serverMap.get(s.canonicalKey)!;
      if (s.stars > existing.stars) existing.stars = s.stars;
      if (s.official) existing.official = true;
      if (s.tools && s.tools.length > 0 && existing.tools.length === 0) {
        existing.tools = s.tools;
      }
    }
  }

  const allServers = Array.from(serverMap.values());
  console.log(`\n🎉 Total unique MCP servers indexed: ${allServers.length}`);

  // Export JSON and SQL files
  exportToJson(allServers, jsonPath);
  exportToSql(allServers, sqlPath);

  // Direct sync if requested
  if (shouldSync) {
    await syncToWorkerApi(allServers, workerUrl, syncSecret);
  }

  console.log('\n✅ Backfill complete!');
  console.log('👉 To load into local D1:');
  console.log(`   cd ../worker && npx wrangler d1 execute mcp-search-db --local --file=../backfill/${sqlPath}`);
  console.log('👉 To load into remote D1:');
  console.log(`   cd ../worker && npx wrangler d1 execute mcp-search-db --remote --file=../backfill/${sqlPath}\n`);
}

main().catch(err => {
  console.error('Fatal error during backfill:', err);
  process.exit(1);
});
