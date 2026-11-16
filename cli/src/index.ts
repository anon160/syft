#!/usr/bin/env node

/**
 * Syft CLI — Instant Search & Auto-Install for Model Context Protocol Servers
 */

import { getClientConfigPath, readConfigFile, writeConfigFile, SupportedClient } from './config-manager.js';

const API_BASE = process.env.SYFT_API_URL || 'https://syft.spectrust-mcp.workers.dev';

function printHelp() {
  console.log(`
🌐 Syft CLI — Model Context Protocol Package Manager

Usage:
  npx syft search <query>             Search for MCP servers by capability or keyword
  npx syft add <name> [--client=...]  Auto-install and configure an MCP server
  npx syft list [--client=...]        List currently installed MCP servers
  npx syft probe <url>                Harmless protocol inspection of a remote endpoint

Options:
  --client=claude    Target Claude Desktop (default)
  --client=cursor    Target Cursor (.cursor/mcp.json)

Examples:
  npx syft search postgres
  npx syft add postgres
  npx syft add sqlite --client=cursor
  npx syft list
`);
}

async function handleSearch(query: string) {
  if (!query) {
    console.error('Error: Please provide a search query.');
    process.exit(1);
  }

  console.log(`🔍 Searching Syft index for "${query}"...\n`);
  try {
    const res = await fetch(`${API_BASE}/api/search?q=${encodeURIComponent(query)}&limit=8`);
    if (!res.ok) {
      throw new Error(`API returned HTTP ${res.status}`);
    }

    const data: any = await res.json();
    const servers = data.servers || [];

    if (servers.length === 0) {
      console.log('No matching MCP servers found.');
      return;
    }

    for (const s of servers) {
      const officialBadge = s.official ? ' [Official]' : '';
      const starBadge = s.stars > 0 ? ` ⭐ ${s.stars}` : '';
      const cleanKey = (s.canonical_key || s.name)
        .toLowerCase()
        .replace(/^(mcp-server[:\s_-]*|mcp[:\s_-]*)/i, '')
        .replace(/[^a-z0-9_-]/g, '-')
        .replace(/^-+|-+$/g, '');

      console.log(`📦 \x1b[1m${s.name}\x1b[0m${officialBadge}${starBadge}`);
      console.log(`   ${(s.description || 'No description').slice(0, 100)}...`);
      console.log(`   \x1b[90mInstall:\x1b[0m npx syft add ${cleanKey}\n`);
    }
  } catch (err: any) {
    console.error('Failed to search:', err.message);
    process.exit(1);
  }
}

async function handleAdd(serverName: string, client: SupportedClient) {
  if (!serverName) {
    console.error('Error: Please specify the name of the server to add (e.g. "npx syft add postgres")');
    process.exit(1);
  }

  console.log(`📦 Fetching server details for "${serverName}" from Syft...`);
  try {
    const res = await fetch(`${API_BASE}/api/search?q=${encodeURIComponent(serverName)}&limit=1`);
    if (!res.ok) {
      throw new Error(`API returned HTTP ${res.status}`);
    }

    const data: any = await res.json();
    const server = (data.servers || [])[0];

    if (!server) {
      console.error(`\n❌ Could not find an MCP server matching "${serverName}".`);
      console.error(`Try searching first: npx syft search ${serverName}`);
      process.exit(1);
    }

    const cleanKey = server.name
      .toLowerCase()
      .replace(/^(mcp-server[:\s_-]*|mcp[:\s_-]*)/i, '')
      .replace(/[^a-z0-9_-]/g, '-')
      .replace(/^-+|-+$/g, '');

    // Resolve runner command and args
    let command = 'npx';
    let args: string[] = ['-y', server.package_name || server.name];

    if (server.package_registry === 'pypi') {
      command = 'uvx';
      args = [server.package_name || server.name];
    }

    const configPath = getClientConfigPath(client);
    console.log(`⚙️  Target config: \x1b[90m${configPath}\x1b[0m`);

    const existingConfig = readConfigFile(configPath);
    existingConfig.mcpServers[cleanKey] = {
      command,
      args
    };

    writeConfigFile(configPath, existingConfig);

    console.log(`\n✨ \x1b[32mSuccessfully added "${cleanKey}" to ${client === 'claude' ? 'Claude Desktop' : 'Cursor'}!\x1b[0m`);
    console.log(`📄 Backup saved to: \x1b[90m${configPath}.bak\x1b[0m`);
    console.log(`🔄 Restart ${client === 'claude' ? 'Claude Desktop' : 'Cursor'} to activate your new tools.\n`);
  } catch (err: any) {
    console.error(`\n❌ Failed to add server:`, err.message);
    process.exit(1);
  }
}

function handleList(client: SupportedClient) {
  const configPath = getClientConfigPath(client);
  console.log(`📄 Reading: \x1b[90m${configPath}\x1b[0m\n`);

  const config = readConfigFile(configPath);
  const installed = Object.entries(config.mcpServers);

  if (installed.length === 0) {
    console.log(`No MCP servers currently installed in ${client}.`);
    console.log(`Find and install one: npx syft search postgres`);
    return;
  }

  console.log(`Installed MCP Servers (${installed.length}):`);
  for (const [name, block] of installed) {
    const cmdStr = block.command ? `${block.command} ${(block.args || []).join(' ')}` : (block.url || 'remote');
    console.log(`  • \x1b[1m${name}\x1b[0m \x1b[90m(${cmdStr})\x1b[0m`);
  }
}

async function handleProbe(url: string) {
  if (!url) {
    console.error('Error: Please provide a URL or domain to probe.');
    process.exit(1);
  }

  console.log(`📡 Probing MCP endpoint: ${url}...`);
  try {
    const res = await fetch(`${API_BASE}/api/probe`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ url })
    });
    const result: any = await res.json();

    console.log(`\nStatus: \x1b[1m${result.status.toUpperCase()}\x1b[0m`);
    if (result.handshakeMs) console.log(`Handshake Latency: ${result.handshakeMs}ms`);
    if (result.toolsCount !== undefined) console.log(`Exposed Tools: ${result.toolsCount}`);
    if (result.error) console.log(`Note: ${result.error}`);
  } catch (err: any) {
    console.error('Probe failed:', err.message);
  }
}

async function main() {
  const args = process.argv.slice(2);
  const command = args[0];

  const clientArg = args.find(a => a.startsWith('--client='));
  const client: SupportedClient = clientArg?.split('=')[1] === 'cursor' ? 'cursor' : 'claude';

  if (!command || command === 'help' || command === '--help' || command === '-h') {
    printHelp();
    return;
  }

  if (command === 'search') {
    await handleSearch(args[1]);
  } else if (command === 'add' || command === 'install') {
    await handleAdd(args[1], client);
  } else if (command === 'list' || command === 'ls') {
    handleList(client);
  } else if (command === 'probe') {
    await handleProbe(args[1]);
  } else {
    console.error(`Unknown command: "${command}"`);
    printHelp();
    process.exit(1);
  }
}

main().catch(err => {
  console.error('Fatal CLI error:', err);
  process.exit(1);
});
