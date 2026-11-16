import fs from 'node:fs';
import path from 'node:path';
import os from 'node:os';

export type SupportedClient = 'claude' | 'cursor';

export function getClientConfigPath(client: SupportedClient = 'claude'): string {
  const platform = os.platform();
  const homedir = os.homedir();

  if (client === 'cursor') {
    // Check if current directory has a workspace .cursor folder
    const localCursor = path.join(process.cwd(), '.cursor', 'mcp.json');
    if (fs.existsSync(path.dirname(localCursor))) {
      return localCursor;
    }
    // Fall back to global user directory
    return path.join(homedir, '.cursor', 'mcp.json');
  }

  // Claude Desktop paths
  if (platform === 'darwin') {
    return path.join(homedir, 'Library', 'Application Support', 'Claude', 'claude_desktop_config.json');
  }
  if (platform === 'win32') {
    const appData = process.env.APPDATA || path.join(homedir, 'AppData', 'Roaming');
    return path.join(appData, 'Claude', 'claude_desktop_config.json');
  }
  // Linux / BSD
  return path.join(homedir, '.config', 'Claude', 'claude_desktop_config.json');
}

export interface McpServerConfigBlock {
  command?: string;
  args?: string[];
  env?: Record<string, string>;
  url?: string;
}

export function readConfigFile(filePath: string): { mcpServers: Record<string, McpServerConfigBlock> } {
  if (!fs.existsSync(filePath)) {
    return { mcpServers: {} };
  }
  try {
    const raw = fs.readFileSync(filePath, 'utf-8');
    const parsed = JSON.parse(raw);
    if (!parsed.mcpServers || typeof parsed.mcpServers !== 'object') {
      parsed.mcpServers = {};
    }
    return parsed;
  } catch (err: any) {
    throw new Error(`Failed to parse existing config at ${filePath}: ${err.message}`);
  }
}

export function writeConfigFile(filePath: string, data: any): void {
  const dir = path.dirname(filePath);
  if (!fs.existsSync(dir)) {
    fs.mkdirSync(dir, { recursive: true });
  }

  // Backup existing file if present
  if (fs.existsSync(filePath)) {
    try {
      fs.copyFileSync(filePath, `${filePath}.bak`);
    } catch {
      // Ignore backup failure
    }
  }

  fs.writeFileSync(filePath, JSON.stringify(data, null, 2), 'utf-8');
}
