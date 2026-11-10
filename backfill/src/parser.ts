import { ExtractedTool } from './types.js';

/**
 * Estimates token overhead for a tool definition in an agent context window.
 * Formula: ~60 base tokens + approx. 1 token per 3.5 characters in description.
 */
export function estimateTokenCost(name: string, description: string): number {
  const baseCost = 60;
  const descTokens = Math.ceil((description || '').length / 3.5);
  return baseCost + descTokens;
}

/**
 * Parses tool names and descriptions from README markdown.
 */
export function parseToolsFromReadme(readme: string): ExtractedTool[] {
  if (!readme) return [];

  const tools: ExtractedTool[] = [];
  const seenNames = new Set<string>();

  // Look for tools section
  const toolsSectionRegex = /#{1,4}\s*(?:Available\s+)?Tools(?:\s+Provided)?([\s\S]*?)(?=#{1,4}\s+[A-Z]|$)/i;
  const match = readme.match(toolsSectionRegex);
  const targetText = match ? match[1] : readme;

  // Pattern 1: Bullet lists like `- \`tool_name\`: description` or `- **tool_name**: description`
  const bulletRegex = /^[*-]\s+(?:`|\*\*)([a-zA-Z0-9_\-]+)(?:`|\*\*)\s*(?::|-)?\s+(.+)$/gm;
  let bMatch: RegExpExecArray | null;
  while ((bMatch = bulletRegex.exec(targetText)) !== null) {
    const name = bMatch[1].trim();
    const desc = bMatch[2].trim().replace(/^[:\-]\s*/, '');
    if (!seenNames.has(name) && name.length > 1 && !['npm', 'pnpm', 'yarn', 'bun', 'pip', 'python'].includes(name.toLowerCase())) {
      seenNames.add(name);
      tools.push({
        name,
        description: desc.slice(0, 300),
        tokenCost: estimateTokenCost(name, desc)
      });
    }
  }

  // Pattern 2: Markdown tables with | Tool | Description |
  const tableRowRegex = /\|\s*`?([a-zA-Z0-9_\-]+)`?\s*\|\s*([^|]+)\|/g;
  let tMatch: RegExpExecArray | null;
  while ((tMatch = tableRowRegex.exec(targetText)) !== null) {
    const name = tMatch[1].trim();
    const desc = tMatch[2].trim();
    if (
      !seenNames.has(name) &&
      name.toLowerCase() !== 'tool' &&
      name.toLowerCase() !== 'name' &&
      !name.startsWith('---') &&
      name.length > 1
    ) {
      seenNames.add(name);
      tools.push({
        name,
        description: desc.slice(0, 300),
        tokenCost: estimateTokenCost(name, desc)
      });
    }
  }

  return tools;
}

/**
 * Generates ready-to-paste Claude Desktop / Cursor JSON config.
 */
export function generateClientConfig(
  name: string,
  registry: 'npm' | 'pypi' | 'docker' | 'none',
  pkgName?: string,
  envVars?: Record<string, string>
): string {
  const cleanKey = name.toLowerCase().replace(/^(mcp-server-|mcp-)/, '').replace(/[^a-z0-9_-]/g, '-');
  const targetPkg = pkgName || name;

  let serverConfig: any = {};

  if (registry === 'npm') {
    serverConfig = {
      command: 'npx',
      args: ['-y', targetPkg]
    };
  } else if (registry === 'pypi') {
    serverConfig = {
      command: 'uvx',
      args: [targetPkg]
    };
  } else if (registry === 'docker') {
    serverConfig = {
      command: 'docker',
      args: ['run', '-i', '--rm', targetPkg]
    };
  } else {
    serverConfig = {
      command: targetPkg,
      args: []
    };
  }

  if (envVars && Object.keys(envVars).length > 0) {
    serverConfig.env = envVars;
  }

  const fullConfig = {
    mcpServers: {
      [cleanKey]: serverConfig
    }
  };

  return JSON.stringify(fullConfig, null, 2);
}
