/**
 * Multi-Client Configuration Generator for MCP Servers
 * Generates tailored configuration snippets for Claude Desktop, Cursor, Zed, Windsurf, and Claude Code CLI.
 */

export type ClientTarget = 'claude' | 'cursor' | 'zed' | 'windsurf' | 'claude-cli';

export interface ClientConfigOptions {
  name: string;
  command?: string;
  args?: string[];
  packageRegistry?: string;
  packageName?: string;
  remoteUrl?: string | null;
  description?: string;
}

// Common integrations and their standard environment variables
const KNOWN_ENV_VARS: Record<string, Record<string, string>> = {
  postgres: { DATABASE_URL: 'postgresql://username:password@localhost:5432/mydb' },
  sqlite: { DATABASE_PATH: '/absolute/path/to/local.db' },
  github: { GITHUB_PERSONAL_ACCESS_TOKEN: 'ghp_your_token_here' },
  gitlab: { GITLAB_PERSONAL_ACCESS_TOKEN: 'glpat-your_token_here' },
  slack: { SLACK_BOT_TOKEN: 'xoxb-your-bot-token', SLACK_TEAM_ID: 'T01234567' },
  'brave-search': { BRAVE_API_KEY: 'BSA_your_brave_api_key' },
  sentry: { SENTRY_AUTH_TOKEN: 'sntrys_your_auth_token' },
  'google-maps': { GOOGLE_MAPS_API_KEY: 'AIzaSy_your_api_key' },
  notion: { NOTION_API_KEY: 'secret_your_notion_key' },
  linear: { LINEAR_API_KEY: 'lin_api_your_key' }
};

/**
 * Automatically extracts or predicts required environment variables for a server.
 */
export function detectEnvironmentVariables(name: string, description?: string): Record<string, string> {
  const cleanName = name.toLowerCase().replace(/^(mcp-server-|mcp-)/, '').trim();

  // Check known map
  for (const [key, vars] of Object.entries(KNOWN_ENV_VARS)) {
    if (cleanName.includes(key)) {
      return { ...vars };
    }
  }

  // Regex heuristic for environment variable names in description (e.g. SLACK_TOKEN, API_KEY)
  const envVars: Record<string, string> = {};
  if (description) {
    const matches = description.match(/\b[A-Z0-9_]{3,}_(?:KEY|TOKEN|SECRET|URL|PATH|ID)\b/g);
    if (matches) {
      for (const m of matches) {
        if (!envVars[m]) {
          envVars[m] = `YOUR_${m}_HERE`;
        }
      }
    }
  }

  return envVars;
}

/**
 * Generates client-specific configuration snippets.
 */
export function generateClientSnippet(target: ClientTarget, options: ClientConfigOptions): string {
  const cleanKey = options.name
    .toLowerCase()
    .replace(/^(mcp-server-|mcp-)/, '')
    .replace(/[^a-z0-9_-]/g, '-');

  const env = detectEnvironmentVariables(options.name, options.description);
  const hasEnv = Object.keys(env).length > 0;

  // Remote SSE / Hosted Endpoint handling
  if (options.remoteUrl) {
    if (target === 'claude-cli') {
      return `claude mcp add ${cleanKey} --transport sse ${options.remoteUrl}`;
    }
    const rootKey = target === 'zed' ? 'context_servers' : 'mcpServers';
    return JSON.stringify(
      {
        [rootKey]: {
          [cleanKey]: {
            url: options.remoteUrl
          }
        }
      },
      null,
      2
    );
  }

  // Determine standard runner command and args
  let command = options.command || 'npx';
  let args = options.args || [];

  if (args.length === 0) {
    if (options.packageRegistry === 'pypi') {
      command = 'uvx';
      args = [options.packageName || options.name];
    } else {
      command = 'npx';
      args = ['-y', options.packageName || options.name];
    }
  }

  // Target 1: Claude Code CLI
  if (target === 'claude-cli') {
    const envFlags = hasEnv
      ? Object.entries(env)
          .map(([k, v]) => `-e ${k}="${v}" `)
          .join('')
      : '';
    return `claude mcp add ${cleanKey} ${envFlags}-- ${command} ${args.join(' ')}`;
  }

  // Target 2: Standard JSON block (Claude Desktop, Cursor, Windsurf, Zed)
  const serverBlock: Record<string, any> = {
    command,
    args
  };

  if (hasEnv) {
    serverBlock.env = env;
  }

  const rootKey = target === 'zed' ? 'context_servers' : 'mcpServers';

  return JSON.stringify(
    {
      [rootKey]: {
        [cleanKey]: serverBlock
      }
    },
    null,
    2
  );
}
