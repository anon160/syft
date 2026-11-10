-- Auto-generated MCP Seed SQL

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'df698f9d-1103-4606-8758-b1deae91ac3a',
  'github.com/modelcontextprotocol/servers#src/postgres',
  'MCP Server: postgres',
  'Read-only queries, schema inspection, and data exploration for PostgreSQL databases',
  'https://github.com/modelcontextprotocol/servers/tree/main/src/postgres',
  'https://modelcontextprotocol.io',
  'npm',
  '@modelcontextprotocol/server-postgres',
  'npx -y @modelcontextprotocol/server-postgres',
  '{
  "mcpServers": {
    "postgres": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-postgres"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45000,
  4200,
  120,
  '2026-11-10T13:09:54.914Z',
  180,
  'active',
  1,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5d9f5f0a-c3bd-4d5f-87af-076131665382',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelcontextprotocol/servers#src/postgres'),
  'postgres_primary_tool',
  'Read-only queries, schema inspection, and data exploration for PostgreSQL databases',
  150,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '7337d52b-6e43-4afc-afac-ec5710280296',
  'github.com/modelcontextprotocol/servers#src/sqlite',
  'MCP Server: sqlite',
  'Query and manipulate local SQLite databases and schemas',
  'https://github.com/modelcontextprotocol/servers/tree/main/src/sqlite',
  'https://modelcontextprotocol.io',
  'npm',
  '@modelcontextprotocol/server-sqlite',
  'npx -y @modelcontextprotocol/server-sqlite',
  '{
  "mcpServers": {
    "sqlite": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-sqlite"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45000,
  4200,
  120,
  '2026-11-10T13:09:54.916Z',
  180,
  'active',
  1,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8c039879-ff80-4e64-842d-9851b0025466',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelcontextprotocol/servers#src/sqlite'),
  'sqlite_primary_tool',
  'Query and manipulate local SQLite databases and schemas',
  150,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'd65e2755-0221-4e98-9523-ff902e6ca4de',
  'github.com/modelcontextprotocol/servers#src/filesystem',
  'MCP Server: filesystem',
  'Secure local file operations within configured directories',
  'https://github.com/modelcontextprotocol/servers/tree/main/src/filesystem',
  'https://modelcontextprotocol.io',
  'npm',
  '@modelcontextprotocol/server-filesystem',
  'npx -y @modelcontextprotocol/server-filesystem',
  '{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-filesystem"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45000,
  4200,
  120,
  '2026-11-10T13:09:54.916Z',
  180,
  'active',
  1,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '45e0e33a-e7b0-44d1-901b-0e0ae428245e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelcontextprotocol/servers#src/filesystem'),
  'filesystem_primary_tool',
  'Secure local file operations within configured directories',
  150,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '9b5411a1-c3b7-4e39-a37e-577530e3fd62',
  'github.com/modelcontextprotocol/servers#src/github',
  'MCP Server: github',
  'GitHub API integration for repos, issues, pull requests, and code searches',
  'https://github.com/modelcontextprotocol/servers/tree/main/src/github',
  'https://modelcontextprotocol.io',
  'npm',
  '@modelcontextprotocol/server-github',
  'npx -y @modelcontextprotocol/server-github',
  '{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-github"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45000,
  4200,
  120,
  '2026-11-10T13:09:54.916Z',
  180,
  'active',
  1,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd4371b87-394c-41f1-a00a-054411489260',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelcontextprotocol/servers#src/github'),
  'github_primary_tool',
  'GitHub API integration for repos, issues, pull requests, and code searches',
  150,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'bd5ccbc0-7726-4df1-819c-c58e0a138eea',
  'github.com/modelcontextprotocol/servers#src/git',
  'MCP Server: git',
  'Read, search, and manipulate local Git repositories and commit logs',
  'https://github.com/modelcontextprotocol/servers/tree/main/src/git',
  'https://modelcontextprotocol.io',
  'npm',
  '@modelcontextprotocol/server-git',
  'npx -y @modelcontextprotocol/server-git',
  '{
  "mcpServers": {
    "git": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-git"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45000,
  4200,
  120,
  '2026-11-10T13:09:54.916Z',
  180,
  'active',
  1,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '41550fb8-1102-4881-b4a7-9bfdef6d30b4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelcontextprotocol/servers#src/git'),
  'git_primary_tool',
  'Read, search, and manipulate local Git repositories and commit logs',
  150,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '5c89bba3-831a-477a-8f16-486f0c167ae5',
  'github.com/modelcontextprotocol/servers#src/gitlab',
  'MCP Server: gitlab',
  'GitLab API integration for project management, issues, and merge requests',
  'https://github.com/modelcontextprotocol/servers/tree/main/src/gitlab',
  'https://modelcontextprotocol.io',
  'npm',
  '@modelcontextprotocol/server-gitlab',
  'npx -y @modelcontextprotocol/server-gitlab',
  '{
  "mcpServers": {
    "gitlab": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-gitlab"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45000,
  4200,
  120,
  '2026-11-10T13:09:54.916Z',
  180,
  'active',
  1,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b43823c1-3959-475b-9072-1305c2fe6ab8',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelcontextprotocol/servers#src/gitlab'),
  'gitlab_primary_tool',
  'GitLab API integration for project management, issues, and merge requests',
  150,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '764c0ea0-8be7-4041-936f-b51fe688ab97',
  'github.com/modelcontextprotocol/servers#src/slack',
  'MCP Server: slack',
  'Interact with Slack channels, messages, and threads',
  'https://github.com/modelcontextprotocol/servers/tree/main/src/slack',
  'https://modelcontextprotocol.io',
  'npm',
  '@modelcontextprotocol/server-slack',
  'npx -y @modelcontextprotocol/server-slack',
  '{
  "mcpServers": {
    "slack": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-slack"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45000,
  4200,
  120,
  '2026-11-10T13:09:54.916Z',
  180,
  'active',
  1,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8816dc53-c2a6-485b-b5f5-f10a20d6e208',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelcontextprotocol/servers#src/slack'),
  'slack_primary_tool',
  'Interact with Slack channels, messages, and threads',
  150,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '415e6aad-49a9-4921-967c-18692eb96fef',
  'github.com/modelcontextprotocol/servers#src/brave-search',
  'MCP Server: brave-search',
  'Web and local search capabilities using the Brave Search API',
  'https://github.com/modelcontextprotocol/servers/tree/main/src/brave-search',
  'https://modelcontextprotocol.io',
  'npm',
  '@modelcontextprotocol/server-brave-search',
  'npx -y @modelcontextprotocol/server-brave-search',
  '{
  "mcpServers": {
    "brave-search": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-brave-search"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45000,
  4200,
  120,
  '2026-11-10T13:09:54.916Z',
  180,
  'active',
  1,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '342a5ed9-e649-4be5-9944-8588558a24d5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelcontextprotocol/servers#src/brave-search'),
  'brave-search_primary_tool',
  'Web and local search capabilities using the Brave Search API',
  150,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '0ac0a570-11ed-4089-b2a5-2e0c27387a96',
  'github.com/modelcontextprotocol/servers#src/fetch',
  'MCP Server: fetch',
  'Efficient web page fetching and HTML-to-markdown conversion for agents',
  'https://github.com/modelcontextprotocol/servers/tree/main/src/fetch',
  'https://modelcontextprotocol.io',
  'npm',
  '@modelcontextprotocol/server-fetch',
  'npx -y @modelcontextprotocol/server-fetch',
  '{
  "mcpServers": {
    "fetch": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-fetch"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45000,
  4200,
  120,
  '2026-11-10T13:09:54.916Z',
  180,
  'active',
  1,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7cace537-03b2-4447-bb62-f954a339d745',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelcontextprotocol/servers#src/fetch'),
  'fetch_primary_tool',
  'Efficient web page fetching and HTML-to-markdown conversion for agents',
  150,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '0aa0641a-6b11-460f-9d8c-411bb7b9066a',
  'github.com/modelcontextprotocol/servers#src/puppeteer',
  'MCP Server: puppeteer',
  'Browser automation, screenshot capturing, and JavaScript execution via Puppeteer',
  'https://github.com/modelcontextprotocol/servers/tree/main/src/puppeteer',
  'https://modelcontextprotocol.io',
  'npm',
  '@modelcontextprotocol/server-puppeteer',
  'npx -y @modelcontextprotocol/server-puppeteer',
  '{
  "mcpServers": {
    "puppeteer": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-puppeteer"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45000,
  4200,
  120,
  '2026-11-10T13:09:54.916Z',
  180,
  'active',
  1,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '30be24b2-a8d6-47e2-8b61-7b60e984bf14',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelcontextprotocol/servers#src/puppeteer'),
  'puppeteer_primary_tool',
  'Browser automation, screenshot capturing, and JavaScript execution via Puppeteer',
  150,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'cb7f2a1a-8a52-4d5a-8b96-4a55ac76df3a',
  'github.com/modelcontextprotocol/servers#src/sentry',
  'MCP Server: sentry',
  'Retrieve issues and error telemetry from Sentry.io',
  'https://github.com/modelcontextprotocol/servers/tree/main/src/sentry',
  'https://modelcontextprotocol.io',
  'npm',
  '@modelcontextprotocol/server-sentry',
  'npx -y @modelcontextprotocol/server-sentry',
  '{
  "mcpServers": {
    "sentry": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-sentry"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45000,
  4200,
  120,
  '2026-11-10T13:09:54.916Z',
  180,
  'active',
  1,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7295b368-f84b-47de-bf3a-1cd876fc0bb1',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelcontextprotocol/servers#src/sentry'),
  'sentry_primary_tool',
  'Retrieve issues and error telemetry from Sentry.io',
  150,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'bbba7bf4-34a7-49b7-917d-794c2df91121',
  'github.com/modelcontextprotocol/servers#src/google-maps',
  'MCP Server: google-maps',
  'Geocoding, route directions, and local place searches via Google Maps API',
  'https://github.com/modelcontextprotocol/servers/tree/main/src/google-maps',
  'https://modelcontextprotocol.io',
  'npm',
  '@modelcontextprotocol/server-google-maps',
  'npx -y @modelcontextprotocol/server-google-maps',
  '{
  "mcpServers": {
    "google-maps": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-google-maps"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45000,
  4200,
  120,
  '2026-11-10T13:09:54.916Z',
  180,
  'active',
  1,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0c4ee55c-e636-453a-ad63-c9eada1be4e1',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelcontextprotocol/servers#src/google-maps'),
  'google-maps_primary_tool',
  'Geocoding, route directions, and local place searches via Google Maps API',
  150,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'a4d8abe9-2d51-4615-b557-793d621333f0',
  'github.com/modelcontextprotocol/servers#src/memory',
  'MCP Server: memory',
  'Knowledge graph-based persistent memory for LLM context retention',
  'https://github.com/modelcontextprotocol/servers/tree/main/src/memory',
  'https://modelcontextprotocol.io',
  'npm',
  '@modelcontextprotocol/server-memory',
  'npx -y @modelcontextprotocol/server-memory',
  '{
  "mcpServers": {
    "memory": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-memory"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45000,
  4200,
  120,
  '2026-11-10T13:09:54.916Z',
  180,
  'active',
  1,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '52fc1c53-78e5-4f8e-a32b-37f203509458',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelcontextprotocol/servers#src/memory'),
  'memory_primary_tool',
  'Knowledge graph-based persistent memory for LLM context retention',
  150,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'd86e601c-eed3-4bdc-a866-7438a6815e45',
  'github.com/modelcontextprotocol/servers#src/sequential-thinking',
  'MCP Server: sequential-thinking',
  'Dynamic step-by-step problem solving and reasoning tool for complex tasks',
  'https://github.com/modelcontextprotocol/servers/tree/main/src/sequential-thinking',
  'https://modelcontextprotocol.io',
  'npm',
  '@modelcontextprotocol/server-sequential-thinking',
  'npx -y @modelcontextprotocol/server-sequential-thinking',
  '{
  "mcpServers": {
    "sequential-thinking": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-sequential-thinking"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45000,
  4200,
  120,
  '2026-11-10T13:09:54.922Z',
  180,
  'active',
  1,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2926690c-86d2-47c0-a025-7c260c7ebc80',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelcontextprotocol/servers#src/sequential-thinking'),
  'sequential-thinking_primary_tool',
  'Dynamic step-by-step problem solving and reasoning tool for complex tasks',
  150,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '8474b189-0e60-40da-b902-1c2ec323b964',
  'github.com/modelcontextprotocol/servers#src/everart',
  'MCP Server: everart',
  'AI image generation and manipulation using EverArt API',
  'https://github.com/modelcontextprotocol/servers/tree/main/src/everart',
  'https://modelcontextprotocol.io',
  'npm',
  '@modelcontextprotocol/server-everart',
  'npx -y @modelcontextprotocol/server-everart',
  '{
  "mcpServers": {
    "everart": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-everart"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45000,
  4200,
  120,
  '2026-11-10T13:09:54.923Z',
  180,
  'active',
  1,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b7b68f7b-ad5f-4d17-94f4-3a93b911766b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelcontextprotocol/servers#src/everart'),
  'everart_primary_tool',
  'AI image generation and manipulation using EverArt API',
  150,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '9bac8e67-800c-4333-bcc0-58e36f414b5b',
  'github.com/n8n-io/n8n',
  'n8n',
  'Fair-code workflow automation platform with native AI capabilities. Combine visual building with custom code, self-host or cloud, 400+ integrations.',
  'https://github.com/n8n-io/n8n',
  'https://n8n.io',
  'npm',
  'n8n',
  'npx -y n8n',
  '{
  "mcpServers": {
    "n8n": {
      "command": "npx",
      "args": [
        "-y",
        "n8n"
      ]
    }
  }
}',
  'stdio',
  NULL,
  209992,
  61432,
  1226,
  '2026-11-10T13:09:07Z',
  136,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e10d18d0-f49a-426f-9e41-6a0634d74f60',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/n8n-io/n8n'),
  'Self-Hostable',
  'Deploy anywhere',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5d3a20dd-7eb4-402c-9f93-23a6c541dc96',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/n8n-io/n8n'),
  'Extensible',
  'Add your own nodes and functionality',
  71,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'bbd21689-be11-40f9-9f05-9cbc804fb18f',
  'github.com/google-gemini/gemini-cli',
  'gemini-cli',
  'An open-source AI agent that brings the power of Gemini directly into your terminal.',
  'https://github.com/google-gemini/gemini-cli',
  'https://geminicli.com',
  'npm',
  'gemini-cli',
  'npx -y gemini-cli',
  '{
  "mcpServers": {
    "gemini-cli": {
      "command": "npx",
      "args": [
        "-y",
        "gemini-cli"
      ]
    }
  }
}',
  'stdio',
  NULL,
  108754,
  14928,
  727,
  '2026-11-10T01:10:56Z',
  160,
  'active',
  0,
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

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '2659e9f4-95a2-440e-a1f4-20eec3aed30b',
  'github.com/D4Vinci/Scrapling',
  'Scrapling',
  '🕷️ The BEST Web Scraping framework that handles everything from a single request to a full-scale crawl! Don''t be shy, join here: https://discord.gg/EMgGbDceNQ and follow here for daily tips and tricks: https://x.com/Scrapling_dev',
  'https://github.com/D4Vinci/Scrapling',
  'https://scrapling.readthedocs.io/en/latest/',
  'pypi',
  'Scrapling',
  'uvx Scrapling',
  '{
  "mcpServers": {
    "scrapling": {
      "command": "uvx",
      "args": [
        "Scrapling"
      ]
    }
  }
}',
  'stdio',
  NULL,
  100899,
  10537,
  22,
  '2026-11-09T10:36:37Z',
  186,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ca780ec3-3591-4b79-9f3c-a9836dce3f2e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/D4Vinci/Scrapling'),
  'Library',
  'Time (ms)',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd3fa5f3e-0e56-443e-809d-c0b2ee0e8e48',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/D4Vinci/Scrapling'),
  'Scrapling',
  '2.3',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0a3773e9-d121-4095-af3e-618f381fb081',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/D4Vinci/Scrapling'),
  'AutoScraper',
  '12.58',
  62,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '5690995d-a6b6-47f0-b2c3-23d8d20407a6',
  'github.com/koala73/worldmonitor',
  'worldmonitor',
  'Real-time global intelligence dashboard. AI-powered news aggregation, geopolitical monitoring, and infrastructure tracking in a unified situational awareness interface',
  'https://github.com/koala73/worldmonitor',
  'https://worldmonitor.app',
  'npm',
  'worldmonitor',
  'npx -y worldmonitor',
  '{
  "mcpServers": {
    "worldmonitor": {
      "command": "npx",
      "args": [
        "-y",
        "worldmonitor"
      ]
    }
  }
}',
  'stdio',
  NULL,
  90439,
  14023,
  324,
  '2026-11-10T13:02:06Z',
  526,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f02fe281-ea58-477e-9e28-6e2325b203ff',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/koala73/worldmonitor'),
  'CLI',
  '— the official [`worldmonitor`](https://www.npmjs.com/package/worldmonitor) npm package (source in [`cli/`](cli/)). Run it with no arguments in a terminal for the [terminal dashboard](https://www.worldmonitor.app/docs/cli-dashboard):',
  127,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a10d5497-8587-418a-ba04-d90935024a60',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/koala73/worldmonitor'),
  'SDKs',
  '— official zero-dependency client libraries mirroring the CLI: Python [`worldmonitor-sdk`](https://pypi.org/project/worldmonitor-sdk/) (source in [`sdk/python/`](sdk/python/)), Ruby [`worldmonitor`](https://rubygems.org/gems/worldmonitor) ([`sdk/ruby/`](sdk/ruby/)), Go [`github.com/koala73/worldmoni',
  195,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '21100833-5de5-4f00-9fac-23d39de6d35c',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/koala73/worldmonitor'),
  'Surface',
  'Get it',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e71fe085-afb5-4a53-afaa-71c529866456',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/koala73/worldmonitor'),
  'Stable',
  'Public deployments built from this repo, actively maintained',
  78,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '6705fd21-2064-4032-9c17-3f700ee83147',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/koala73/worldmonitor'),
  'Category',
  'Technologies',
  64,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'edf9a44f-13ad-41ee-9496-8534fabf41e0',
  'github.com/ruvnet/ruflo',
  'ruflo',
  '🌊 The original agent harness. Deploy intelligent multi-player swarms, coordinate autonomous workflows, and build conversational AI systems. Features adaptive memory, self-learning intelligence, federation, vector RAG integration, and native Claude Code / Codex / Hermes and many more Integrated',
  'https://github.com/ruvnet/ruflo',
  'https://cognitum.one',
  'npm',
  'ruflo',
  'npx -y ruflo',
  '{
  "mcpServers": {
    "ruflo": {
      "command": "npx",
      "args": [
        "-y",
        "ruflo"
      ]
    }
  }
}',
  'stdio',
  NULL,
  81400,
  9583,
  590,
  '2026-11-10T06:27:57Z',
  980,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'bfeb615c-c826-4380-aa62-843eb7bb8f67',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/ruvnet/ruflo'),
  'Yes',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5008b70c-b418-4b44-af41-d001c4a25b06',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/ruvnet/ruflo'),
  'No',
  'Yes',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ae0845a9-558c-4de1-85a1-e461eebc7b88',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/ruvnet/ruflo'),
  'Plugin',
  'What it does',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'bb303579-005a-4098-b740-edea2d6611a8',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/ruvnet/ruflo'),
  'Capability',
  'Description',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8f963e0f-f5d8-4c0b-b02a-1789f56e2bf1',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/ruvnet/ruflo'),
  'Coordination',
  'Manual orchestration',
  66,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ad3e7cdd-49df-48b9-9f71-dd6b680a474f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/ruvnet/ruflo'),
  'Memory',
  'Session-only',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '11120409-813a-40b7-9112-15737fece25e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/ruvnet/ruflo'),
  'Learning',
  'Static behavior',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9bc5ec45-b7ec-4202-bc92-48fb595508d5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/ruvnet/ruflo'),
  'None',
  '12 auto-triggered workers',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f9e26023-1f13-46d9-a6aa-d49683ddd03c',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/ruvnet/ruflo'),
  'Security',
  'Standard',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '630ed46e-4fc7-4613-a934-d653753949e8',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/ruvnet/ruflo'),
  'Doc',
  'When to read it',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5d06f717-df02-46ae-87f7-f473c362a447',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/ruvnet/ruflo'),
  'Section',
  'Topics',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '362c1c11-5f35-402c-904f-b3dddf7b0459',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/ruvnet/ruflo'),
  'Resource',
  'Link',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0a3f167e-a152-4249-8843-36821bba7c12',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/ruvnet/ruflo'),
  'Documentation',
  '[User Guide](docs/USERGUIDE.md)',
  69,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd11f34f4-2365-4569-a80a-ca810997115e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/ruvnet/ruflo'),
  'Enterprise',
  '[ruv.io](https://ruv.io)',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2c2b3486-416a-4cb3-a7b1-c1429f031d96',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/ruvnet/ruflo'),
  'Community',
  '[Agentics Foundation Discord](https://discord.com/invite/dfxmpwkG2D)',
  80,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '263eda2a-a211-49a1-b0ef-f66e21890601',
  'github.com/upstash/context7',
  'context7',
  'Context7 Platform -- Up-to-date docs for AI agents',
  'https://github.com/upstash/context7',
  'https://context7.com',
  'npm',
  'context7',
  'npx -y context7',
  '{
  "mcpServers": {
    "context7": {
      "command": "npx",
      "args": [
        "-y",
        "context7"
      ]
    }
  }
}',
  'stdio',
  NULL,
  64452,
  3231,
  66,
  '2026-11-10T12:19:37Z',
  160,
  'active',
  0,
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

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '11d11ecd-24e5-4774-bd9a-adb0036a6e53',
  'github.com/sansan0/TrendRadar',
  'TrendRadar',
  '⭐AI-driven public opinion & trend monitor with multi-platform aggregation, RSS, and smart alerts.🎯 告别信息过载，你的 AI 舆情监控助手与热点筛选工具！聚合多平台热点 +  RSS 订阅，支持关键词精准筛选。AI 智能筛选新闻 + AI 翻译 +  AI 分析简报直推手机，也支持接入 MCP 架构，赋能 AI 自然语言对话分析、情感洞察与趋势预测等。支持 Docker ，数据本地/云端自持。集成微信/飞书/钉钉/Telegram/邮件/ntfy/bark/slack 等渠道智能推送。',
  'https://github.com/sansan0/TrendRadar',
  'https://trendradar.sandev.cc',
  'pypi',
  'TrendRadar',
  'uvx TrendRadar',
  '{
  "mcpServers": {
    "trendradar": {
      "command": "uvx",
      "args": [
        "TrendRadar"
      ]
    }
  }
}',
  'stdio',
  NULL,
  63562,
  24923,
  39,
  '2026-11-05T00:47:51Z',
  3157,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '61434749-b59c-4b02-bcae-5335e3f18a10',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'text',
  '模式自动清除 Markdown 语法，提供纯文本推送效果',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '09188b5c-304e-4b76-bb2c-2610aa5590f5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  '10',
  '2025.11.17',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '308300a6-7fc2-4b80-8a22-45159e05bd33',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  '88',
  '2025.11.13',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7b19ea3e-90d1-4d4e-99cb-7952a128b90d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  '20',
  '2025.10.29',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '253bf5cc-4283-4f6c-9dab-de778297aba5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'Eason',
  '1',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '22a46169-4f4c-4603-bd78-72957a30ddfd',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'Ocean',
  '20',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a7544951-df79-4d09-bdc2-1f43d46f9bcc',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'daily',
  'current',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a5296dd4-da35-40ae-8776-bd2c3e91888c',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'morning_evening',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7c19b0fd-3fc9-4884-b705-6677863381a2',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'keyword',
  '> 💡 详细配置教程见 [推送内容怎么显示？](#7-推送内容怎么显示) 和 [什么时候给我推送？](#8-什么时候给我推送)

### **精准内容筛选**

设置个人关键词（如：AI、比亚迪、教育政策），只推送相关热点，过滤无关信息

> 💡 **基础配置教程**：[关键词配置 - 基础语法](#关键词基础语法)
>
> 💡 **高级配置教程**：[关键词配置 - 高级配置](#关键词高级配置)
>
> 💡 也可以不做筛选，完整推送所有热点（将 frequency_words.txt 留空）

### **AI 智能筛选新闻**（v6.5.0 新增）

用自然语言描述你的兴趣，AI',
  284,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '59636fb6-631e-4b4c-8d40-2d6ef60258f3',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'CLOUDFLARE_API_TOKEN',
  '上一步创建的 API Token',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '520c58bd-1b3b-47eb-aed4-ea08fd37febe',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'CLOUDFLARE_ACCOUNT_ID',
  '你的 Cloudflare Account ID',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '24cacbe4-649d-4687-a375-ba798db99cac',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'CLOUDFLARE_PROJECT_NAME',
  'Cloudflare Pages 项目名（如 `trendradar`）',
  71,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '23916426-34b6-425a-951b-f27ab91f84e7',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  '587',
  'TLS',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a12298c1-7258-4ad2-8077-ffa819395da1',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  '465',
  'SSL',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'fb7fa587-45a2-4889-abd2-1f935f41e159',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'S3_BUCKET_NAME',
  '存储桶名称（如 `trendradar-data`）',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '77f4aa25-6c84-4b81-90a5-3c9ab17765bf',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'S3_ACCESS_KEY_ID',
  '访问密钥 ID（Access Key ID）',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '860d88a1-501c-4467-a48f-a713de776ea8',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'S3_SECRET_ACCESS_KEY',
  '访问密钥（Secret Access Key）',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '321d6335-9e9b-4d0a-95d6-fa5480d0cdb3',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'S3_ENDPOINT_URL',
  'S3 API 端点（如 R2：`https://<account-id>.r2.cloudflarestorage.com`）',
  78,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'fb74aa74-29fa-4c20-9071-9484b71d8ea1',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'S3_REGION',
  '区域（默认 `auto`，部分服务商可能需要指定）',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0ac3a29f-ad55-480e-a3e3-feb7e9c425c4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'true',
  '配置位置 ↑ → 热点条数 ↓',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '3f145b69-1fb0-4b3e-b21e-530ee4a36afb',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'FEISHU_WEBHOOK_URL',
  '`notification.channels.feishu.webhook_url`',
  72,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0ea05602-6e5b-4a4f-b402-d849d972c3e3',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'AI_ANALYSIS_ENABLED',
  '`ai_analysis.enabled`',
  66,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'abf01655-b584-44c9-9bd0-1ef17e94d9d7',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'AI_API_KEY',
  '`ai.api_key`',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '94be2e98-a1f2-4a9d-bc24-01a4fc7532b3',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'AI_PROVIDER',
  '`ai.provider`',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f819074f-f95f-4195-b719-decb9a79eaff',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'mode',
  '`daily`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'c2eb1905-d629-4f9b-9cba-671f8ac7cb51',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'display_mode',
  '`keyword`',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5a55ac0b-fafa-4a6a-b359-8f1e863f28eb',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'rank_threshold',
  '`5`',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8ef0d873-531f-4bc3-a18c-249f2452b7b7',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'sort_by_position_first',
  '`false`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0f5fc1f9-7dd7-4377-9094-c016b6142cde',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'max_news_per_keyword',
  '`0`',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '32168c62-57bb-42fd-b425-02258ca5f60f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'platform',
  '**按平台聚合**',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ee2de70c-1d7b-462f-882d-aa578c1716dd',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'hotlist',
  '`true`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'fc6f8039-150d-4990-adb9-8a30c0570c7a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'new_items',
  '`false`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9f4d4a71-0483-416e-8c6b-193b13364960',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'rss',
  '`true`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '08dd0fec-4cbc-427e-b9f5-f2a6cefb3ff1',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'standalone',
  '`false`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a617a190-f780-4bf2-9b8f-af4d37ae7c74',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'ai_analysis',
  '`true`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5b3cd497-3554-4c0b-884d-dc627d8e518e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'always_on',
  '全天候监控',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '4f3a1fa5-5865-4ca2-a40b-2793c3ad11ad',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'office_hours',
  '办公时间',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '82ba1f35-7896-482a-b022-433d5031856b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'night_owl',
  '夜猫子',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9e302d3b-761d-4c54-b910-b40160cbfcf2',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'custom',
  '完全自定义',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '1ab0117f-d902-41ff-88f6-89612fdfedff',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'STORAGE_BACKEND',
  '`remote`',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd6fbdeff-69c9-4163-9e68-664e00fe2aa5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'AI_MODEL',
  '`deepseek/deepseek-chat`',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '20037307-0997-4ab3-94d4-266d299a2eb1',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'AI_API_BASE',
  '(自动)',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '64787d92-7e56-47ec-9d67-555e2f79897a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'AI_TEMPERATURE',
  '`1.0`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '1652566f-c2b5-4b95-bd3b-59338e2782ea',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'AI_MAX_TOKENS',
  '`5000`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9bd8b2a6-426a-4555-a4f4-6f8b0e1e4d35',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'AI_TIMEOUT',
  '`120`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '18e13887-0049-462f-a248-6656f06692d3',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/sansan0/TrendRadar'),
  'AI_NUM_RETRIES',
  '`2`',
  61,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'b0920794-41f4-4a90-9d84-468c3617f223',
  'github.com/ChromeDevTools/chrome-devtools-mcp',
  'chrome-devtools-mcp',
  'Chrome DevTools for coding agents',
  'https://github.com/ChromeDevTools/chrome-devtools-mcp',
  'https://developer.chrome.com/docs/devtools/agents',
  'npm',
  'chrome-devtools-mcp',
  'npx -y chrome-devtools-mcp',
  '{
  "mcpServers": {
    "chrome-devtools-mcp": {
      "command": "npx",
      "args": [
        "-y",
        "chrome-devtools-mcp"
      ]
    }
  }
}',
  'stdio',
  NULL,
  55056,
  4579,
  128,
  '2026-11-10T10:53:53Z',
  160,
  'active',
  0,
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

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '934ef348-bf19-4c95-b14a-10e527ac1186',
  'github.com/DeusData/codebase-memory-mcp',
  'codebase-memory-mcp',
  'Local code intelligence for developers and AI agents. Connect code, docs and infrastructure in a persistent graph, with CBM Lens, MCP tools, agent integrations and change-aware test selection.',
  'https://github.com/DeusData/codebase-memory-mcp',
  'https://deusdata.github.io/codebase-memory-mcp/',
  'none',
  'codebase-memory-mcp',
  NULL,
  '{
  "mcpServers": {
    "codebase-memory-mcp": {
      "command": "codebase-memory-mcp",
      "args": []
    }
  }
}',
  'stdio',
  NULL,
  48449,
  4013,
  556,
  '2026-11-10T01:49:49Z',
  9328,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ed1f60b9-5148-4ed3-9153-5c81f4d8c535',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'HTTP',
  'route ↔ call-site matching with confidence scoring',
  75,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '6ae422b8-492f-40e6-870d-e00ace1dfabc',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'CALLS',
  'a callable is invoked at the source site',
  72,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'cb85a023-1ea6-496f-bad4-3513d8bb0362',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'CALL_REFERENCE',
  'a callable is used at a supported reference site (for example, a direct value argument) and resolves to one exact target',
  95,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'c7f3b04a-41bb-4f20-a091-7a6d4d97d14c',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'USAGE',
  'an identifier is used, but a unique callable target is not proven (including ambiguous or complex expressions)',
  92,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2ee154c5-a36c-4bd1-80d8-aec856cd9753',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'SPAWNS',
  'the caller starts another program (`subprocess.run`, `exec.Command`, `posix_spawn`, `Process.Start`, a shell command or Make recipe running a program by path, ...); the target is a `Process` node named after the program, or `<dynamic>` when the program is not a literal. When a shell script, Make rec',
  302,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '86b0d044-a7eb-418c-a33b-282fe6da619c',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'INFRA_MAPS',
  'a Kubernetes Service to each workload whose pod labels carry every `key: value` of the Service''s selector, within one namespace',
  97,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b72b0fcb-9428-414c-af83-c99e16e11d88',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'CONNECTS_TO',
  'a Kubernetes workload or compose service to the Service its containers'' environment addresses (`PRODUCT_CATALOG_SERVICE_ADDR: productcatalogservice:3550`, a URL''s host, `<svc>.<ns>.svc...`, a bare name on an `*_ADDR` / `*_HOST` / `*_URL` / ... key; compose: the project''s `.env` interpolated): a Kube',
  190,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'bd223925-3109-44fd-8288-61122260dee2',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'DEPLOYS',
  'what puts manifests, kustomizations or charts on a cluster, to what it puts there: a Flux Kustomization or Argo Application to the kustomizations / manifests / chart of its path, a Flux HelmRelease to its chart (`spec.chart` or `chartRef` → OCIRepository), a shell command or Make recipe (`kubectl ap',
  359,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5e17b8c6-46d8-488c-93d2-65c1b59aceed',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'DEPENDS_ON',
  'a Helm chart to the charts it declares (the local chart for a resolvable `file://` repository, otherwise an external `Chart`; the edge keeps `repository`), and a `go.mod` / `requirements.txt` file to an external `Package`; a Dockerfile to the `Image`s it builds on (`via: from`, `copy-from`); an `Ima',
  219,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b8cf4ee7-25e6-4013-a9b8-befacffe0f97',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'CONFIGURES',
  'code reading an environment variable to the shared `EnvVar` of that name (`strategy: env_access`); a Kubernetes container, compose service or Dockerfile (`ENV` of the image) setting one to that container''s own `EnvVar` (`strategy: env_set`, with `source`: `value`, `configMapKeyRef`, `secretKeyRef`, ',
  239,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f6e17d17-6cc4-4425-96f7-28cdd6672c83',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'OVERRIDE',
  'with `via: patch`: a Kustomize patch to each object of its kustomization''s build it changes (child → base): a patch file''s documents to the object of the same kind and name; an inline patch (from the kustomization) or a JSON6902 operation file to what its `target` selects (group, version, kind, name',
  217,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '3f84e40e-3ee3-4326-abca-25799abbddb9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'DATA_FLOWS',
  'with arg-to-param mapping + field access chains',
  74,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '478dbb23-36cb-43e7-8606-09c075f29821',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'SIMILAR_TO',
  '(MinHash + LSH near-clone detection, Jaccard scored)',
  75,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '60613961-84c6-4aab-a67b-32380c51debb',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'SEMANTICALLY_RELATED',
  '(vocabulary-mismatch, same-language, score ≥ 0.80)',
  75,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e87c98ba-3106-496a-a694-254616aad36a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Auto-sync',
  'Background watcher detects file changes in projects registered by active MCP sessions, including successful explicit `index_repository` targets, and re-indexes them automatically.',
  112,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ef8706ba-430a-4d35-9b18-ff1a59b488f9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Format',
  'SQLite database, indexes stripped, `VACUUM INTO` compacted, then zstd 1.5.7 compressed (8 to 13:1 ratio typical)',
  92,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '4315e665-0563-4ab6-8556-3938098732aa',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Bootstrap',
  'when no local DB exists but the artifact is present, `index_repository` imports the artifact first, then runs incremental indexing, reusing the shared baseline where possible',
  110,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f88bdfb7-c114-475a-84b8-6bcfba298552',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Optional',
  'shared export is opt-in, and Git commits remain your choice. Add `.codebase-memory/` to `.gitignore` if you prefer everyone to reindex from scratch.',
  103,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '95c82e8c-1fa8-488a-a35e-3a4c29152e10',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Clauses',
  '`MATCH`, `OPTIONAL MATCH`, multiple `MATCH`, `WHERE`, `WITH` (+ `WITH … WHERE`), `RETURN`, `ORDER BY`, `SKIP`, `LIMIT`, `DISTINCT`, `UNWIND`, `UNION` / `UNION ALL`, `CASE`.',
  110,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b35d2029-10b9-4589-85cd-45027aebfa45',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Patterns',
  'labelled nodes, label alternation `(n:A|B)`, relationship types/direction, variable-length paths `[*1..3]`, inline property maps.',
  97,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd501e349-e319-4037-be6f-f8fcb3a648d4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'WHERE',
  '`= <> < <= > >=`, `AND/OR/XOR/NOT`, `IN`, `CONTAINS`, `STARTS WITH`, `ENDS WITH`, `IS [NOT] NULL`, regex `=~`, label test `n:Label`, and `EXISTS { (n)-[:TYPE]->() }` (single-hop existence; great for dead-code, e.g. `WHERE NOT EXISTS { (f)<-[:CALLS]-() }`).',
  134,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b4b47cc1-f430-46b8-9897-83a1cf890634',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Aggregates',
  '`count` (+`DISTINCT`), `sum`, `avg`, `min`, `max`, `collect`.',
  78,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f986029f-1e28-4594-84bc-9576aa0e697a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Functions',
  '`labels`, `type`, `id`, `keys`, `properties`; `toLower/toUpper/toString/toInteger/toFloat/toBoolean`; `size`, `length`, `trim/ltrim/rtrim`, `reverse`; `coalesce`, `substring`, `replace`, `left`, `right`.',
  118,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '94210c62-3ce7-4b96-b5db-0d9ce2a3addc',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'VirusTotal',
  'all 24 executable candidates (unstripped, debug-stripped and stripped) across the eight release products are scanned before smoke/soak (clean is preferred and only the single-Microsoft `!ml` tolerance documented in [SECURITY.md](SECURITY.md#our-release-policy) may pass; the number of engines that re',
  324,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e0b17a6e-3556-4094-a795-994929460b7a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Component',
  'What it adds',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '93680055-1dcc-41bd-9a88-6dd6b8cedb20',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'File',
  'Contents',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a84248c7-f465-46f9-b3d0-4417f782b369',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Workspace',
  'What you can do',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5e8a5001-0884-4997-8e51-5f2d5adcb731',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Layer',
  'What it does',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '10eeac3a-c70a-41e7-879b-c56c2e8ba2cc',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Mode',
  'Use it for',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b68a48cc-0828-4d98-8b44-dd51caf8af81',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'full',
  'Full indexing with semantic analysis. This is the default.',
  77,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '4dce16fd-09f9-43ea-9de4-f740f97945a8',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'moderate',
  'A filtered index with semantic analysis.',
  72,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ae460a68-9feb-4fd0-a530-c3055697639d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'fast',
  'A filtered index without semantic analysis.',
  73,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'c8ac222e-5f4a-430e-bd2f-c4fdaf5bec7c',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'cross-repo-intelligence',
  'Link services across indexed projects, optionally limited by `target_projects`.',
  83,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b1c73817-a771-44a9-bc9e-13b1bd2f1fb5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Operation',
  'Time',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'c7dbd6e4-9253-4839-89e6-afbafc87fcad',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Platform',
  'Archive',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'fd7b3826-4854-4a57-8c5b-b97f3891f6d3',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Package',
  'Contents',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '39d3183f-15fe-43db-bc9b-34fc971f5b93',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'codebase-memory-mcp-ui',
  'Server with CBM Lens embedded (`--ui=true` works)',
  74,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '4664f7fa-fcef-405f-b07b-25a55e3478ef',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'graph-ui',
  'Just the built CBM Lens assets (`dist/`)',
  72,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7cfd1c36-2b22-46a9-a806-d5406e182142',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Requirement',
  'Check',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '67ce9aa9-e5aa-4472-8818-9ba45d91f55a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Suite',
  'Count',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9e7425db-5b92-4f79-b33c-9b7b6b699544',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'darwin',
  'windows> <amd64',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '21bb2e28-bf12-4141-bfec-3765b789d026',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Agent',
  'Activation',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'c4bcaacd-d03d-4c2e-976e-7d75c7047f8d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Detected',
  '`~/.claude.json`',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a228a7e8-8961-456c-ba1a-ef89274d11ca',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Zed',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9974b17a-ebac-44f7-8419-0f5b79dcd935',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'OpenCode',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '433ee1fd-a8eb-4e19-8d5c-a5eb33f93552',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Antigravity',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ca0b9910-803e-42b4-9768-e62eed752205',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Aider',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2ef8d647-0160-4223-ae5d-4d576e7e47c1',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'KiloCode',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a98fb1a7-bfe1-4a0f-ab13-d595f746549c',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Cursor',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ae672f0d-c834-4d0e-93a1-c363000731ee',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Windsurf',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd3ce02fe-9166-4e96-83be-b9ab0361a5de',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'OpenClaw',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9a9ccc65-43b9-4930-ab8b-633a4ce98328',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Kiro',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '332c9131-5561-410b-8309-ce70030c79d8',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Junie',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '540c99b8-f8f9-40c4-95be-c14c9259061a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Hermes',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7a2e4151-2636-4cde-9ef9-1327a39c256d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'OpenHands',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '98ee5484-bca8-4b8f-8760-a2af537a3429',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Cline',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '83b5e61b-555c-4cce-a12c-f979fdab10e5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Warp',
  'Detected, skill only',
  66,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a60328d7-787a-4d31-9346-0ce1d9f636e9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Crush',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a0ea8644-50dd-4528-827c-d31a37e07c25',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Goose',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2ced91f5-1510-4bea-aa8d-cf76018455a8',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Amp',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '51875ec6-9da4-43de-9969-7938794f6792',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Tabnine',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7e3f009d-e5e8-4fe8-9e37-2d9139f84d2a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Conditional',
  'Existing `~/.continue/config.yaml` or `$CBM_CONTINUE_CONFIG_PATH`',
  79,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '4e07d9f9-fc38-4ddf-a704-b7936c1e3422',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'TRAE',
  'Conditional',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '40b131c8-7069-4ec2-9d2d-b4a7ba45aa11',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Pochi',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7f496a39-c0da-4d66-b0bb-f893a1c6b5f4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Pi',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '72bb92fe-e246-49d0-baa8-826f2d3dae4d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'agentty',
  'Detected',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5f0dda20-6b39-4eee-9928-57c557a4a0e5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'index_repository',
  'Index a repository into the graph. A successful call from an active MCP session registers the target for auto-sync while that session remains connected (under `daemon start`, also after it disconnects), subject to the global `auto_watch` setting; CLI calls do not register watches. Waits for the whol',
  182,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'aabad172-a9da-46e0-828b-099dc6b36d78',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'list_projects',
  'List indexed projects with paging; use `detail: "stats"` for node/edge counts and database sizes.',
  88,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0615c558-b182-4cb6-ba7b-74c7dbb698a6',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'delete_project',
  'Remove a project and all its graph data, including its ADR sidecar (`<db>.adr.db`).',
  84,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '190093f2-01e1-4947-8ebd-b934b16bf1fe',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'index_status',
  'Check indexing status of a project.',
  70,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd4e2beeb-c289-40f2-90be-6b3f890fede6',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'check_index_coverage',
  'Check whether exact paths or a scope are indexed and fresh. A clean result means no recorded gap, not proof of completeness.',
  96,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8ab32719-3900-46c9-ae3c-e1670eda262b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'search_graph',
  'Structural, BM25, and semantic search. Page structural rows with `offset`/`limit` and ranked semantic rows independently with `semantic_offset`/`semantic_limit`.',
  106,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '51258511-88ca-4d5f-8e85-14ea121f8a29',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'trace_path',
  'Trace callers, callees, data flow, or cross-service paths (alias: `trace_call_path`). Depth 1 to 15; tests are excluded by default. `mode`: `calls` (default), `data_flow`, `cross_service`, `topology` (Kubernetes objects, routes, controllers and what they deploy; start at a Resource or Route), `deplo',
  235,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'cf8bea3f-eaf9-4638-9a8a-df19288822e1',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'detect_changes',
  'Map git diff to affected symbols + blast radius with risk classification.',
  81,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '633990db-554f-4b6e-881f-1ea1a5f0bd70',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'query_graph',
  'Execute Cypher-like graph queries (read-only).',
  74,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'fb10fcc2-7c68-46aa-bc1e-b67cf2564711',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'get_graph_schema',
  'Node/edge counts, relationship patterns, property definitions per label. Run this first.',
  86,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a0689242-054c-4271-8a2f-b3914363bce8',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'compare_graphs',
  'Compare two indexed snapshots: node/edge additions and removals between a base and a target.',
  87,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8010db6a-4d3d-48ec-8e4e-ee19c92866bc',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'get_code_snippet',
  'Read source code for a function by qualified name.',
  75,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a2d94bda-253a-439a-ad7f-c7e6d8227e59',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'get_file_outline',
  'Declaration outline of one repository-relative file in source order, with optional label filter and paging.',
  91,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'aa86b847-8dcb-41c9-bf51-b5f66e880d86',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'get_architecture',
  'Codebase overview: languages, packages, routes, hotspots, clusters, ADR.',
  81,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'c539e41b-44ef-4d51-ab76-c64db6b316b8',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'search_code',
  'Grep-like text search within indexed project files.',
  75,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9efcc4f2-5d2e-4d42-bcec-a83797ea79c9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'manage_adr',
  'CRUD for Architecture Decision Records (`get` reads, `update` replaces the whole document, `set_sections` rewrites only the named sections and leaves every other byte untouched, `sections` lists headings). Query modes do not wait behind a same-project reindex; writes remain serialized.',
  142,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'af76abac-4cbd-4710-b70a-54907aa0c1c4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'ingest_traces',
  'Store observed call paths or caller/callee pairs under a run label. Both endpoints must resolve to indexed symbols; unresolved names are reported.',
  102,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'c230445d-cb72-4706-bbcb-bef2bb8b90d3',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Variable',
  'Default',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7e35b55e-435d-424f-be5f-bbc2d61a2e6d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'CBM_ALLOWED_ROOT',
  '*(unset)*',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '09aef568-de32-41d7-a967-b41b0b54512b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'CBM_CACHE_DIR',
  '`~/.cache/codebase-memory-mcp`',
  69,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd53c7711-f605-4867-9e60-9731814354f0',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'CBM_DIAGNOSTICS',
  '`false`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '48552104-ff70-4d11-9b21-752ae13ca2f7',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'CBM_DOWNLOAD_URL',
  '*(GitHub releases)*',
  66,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0e9fce8d-bb89-4173-8b4e-6be1eb60959e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'CBM_LOG_LEVEL',
  'role-aware',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '27c7730b-f970-4ba5-8697-420981146f4c',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'CBM_WORKERS',
  '*(detected)*',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '649698db-8745-473d-b0b0-4ded423f5b72',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'CBM_MEM_BUDGET_MB',
  '*(detected)*',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0147bc8a-c8c8-4864-8e38-a31f4d2bb35f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'CBM_DUMP_VERIFY_MIN_RATIO',
  '`0.5`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'de9d9fe7-fbbb-4a19-9dd4-2f0a185228f3',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Problem',
  'Fix',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9c978cbe-1aac-4875-a761-d0003c441918',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Language',
  'What it handles',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '3d2b5fc3-badb-45e2-b8b9-b153a016e02a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Tier',
  'Score',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2530b12c-f330-4048-8f25-67231661dea3',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'Binary',
  'SHA-256 prefix',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'cd97f427-7f5a-4a4b-b160-18187a21faef',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'linux-amd64',
  '`a831cdcafaed7b1f7c23...`',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5281ca8e-e3c9-45e1-9a9b-f1b6bbc920b9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'linux-arm64',
  '`7812062c19030de15ae2...`',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'dbd2f2ee-bd5c-4a05-86a2-ddbfc951e68b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'linux-amd64-portable',
  '`ce11c141431aeadd7885...`',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5622b610-2590-4f4a-96d0-53cb7bada8dd',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'linux-arm64-portable',
  '`403d0fab6204e7129167...`',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '1b9167cf-0971-49d1-b87c-7892fd84233b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'darwin-amd64',
  '`69ca71b4b62fe2336778...`',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f8b56493-dc2b-4e66-a5be-0dc87ebc88b9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'darwin-arm64',
  '`a67b7ccead5d2ca85205...`',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'cb087278-1bc4-4b2f-a211-62bfd44f8465',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'windows-amd64',
  '`7edcd3807ebcfd85ec19...`',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'dc551a36-67dd-4f0f-8b26-7003596ac4f9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DeusData/codebase-memory-mcp'),
  'windows-arm64',
  '`5615aa31e3cdbe6155e7...`',
  68,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '2b8e0a6c-5b1d-4564-ab3e-92dc030b51b7',
  'github.com/reactive-resume/reactive-resume',
  'reactive-resume',
  'A one-of-a-kind resume builder that keeps your privacy in mind. Completely secure, customizable, portable, open-source and free forever. Try it out today!',
  'https://github.com/reactive-resume/reactive-resume',
  'https://rxresu.me',
  'npm',
  'reactive-resume',
  'npx -y reactive-resume',
  '{
  "mcpServers": {
    "reactive-resume": {
      "command": "npx",
      "args": [
        "-y",
        "reactive-resume"
      ]
    }
  }
}',
  'stdio',
  NULL,
  45574,
  4941,
  18,
  '2026-11-08T20:43:39Z',
  1035,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '1d95939b-4ca5-4d5b-b909-8bfa53c95314',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/reactive-resume/reactive-resume'),
  'PostgreSQL',
  '— Accounts, documents, applications, and assistant conversations',
  79,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd8ffdf7c-bb98-4c9f-b655-c5ef48a2e934',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/reactive-resume/reactive-resume'),
  'Redis',
  '(optional) — Shared coordination across instances and resumable assistant replies',
  84,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a8753912-0b85-41c7-8e85-8100f8c9b96b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/reactive-resume/reactive-resume'),
  'SMTP',
  '(optional) — Verification and password-reset emails',
  75,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b738e1d2-1756-4c35-9810-f7bf55d1d7d2',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/reactive-resume/reactive-resume'),
  'Category',
  'Technology',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5734bb03-4abe-471b-b9d3-dfbf43219692',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/reactive-resume/reactive-resume'),
  'Server',
  'Hono on Node.js 24 or Cloudflare Workers',
  72,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e65f426b-3eb5-4601-b4c3-043d85d42b37',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/reactive-resume/reactive-resume'),
  'Language',
  'TypeScript',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b02bc717-add4-4e93-9a87-5781197fdea6',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/reactive-resume/reactive-resume'),
  'Monorepo',
  'pnpm and Turborepo',
  66,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f35dee55-3c98-4dd0-b2a7-20f5c486b14d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/reactive-resume/reactive-resume'),
  'Database',
  'PostgreSQL with Drizzle ORM',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2c0bc402-afc8-4777-b9a8-1f6a7cc9e557',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/reactive-resume/reactive-resume'),
  'API',
  'oRPC, OpenAPI REST, and MCP',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8cb87a6e-beb5-4c65-b6b7-b99e55d241de',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/reactive-resume/reactive-resume'),
  'Auth',
  'Better Auth',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '00b89b62-fcb0-4d56-923a-ebd7aca92fdc',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/reactive-resume/reactive-resume'),
  'Styling',
  'Tailwind CSS',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a55dd56f-613d-4146-a989-95f2d8ed0510',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/reactive-resume/reactive-resume'),
  'TipTap',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ba07440e-b813-488f-98df-fe37bfd7fb83',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/reactive-resume/reactive-resume'),
  'Lingui',
  '## Documentation

The full documentation lives at [docs.rxresu.me](https://docs.rxresu.me):',
  86,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '70f99cdb-d467-4053-b7b1-79b2716c0790',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/reactive-resume/reactive-resume'),
  'Description',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '37fefda2-cadc-401a-a1a6-da82197b3deb',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/reactive-resume/reactive-resume'),
  'Option',
  'Best for',
  63,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'e5896adf-0133-4884-9fda-3b0098704cab',
  'github.com/bytedance/UI-TARS-desktop',
  'UI-TARS-desktop',
  'The Open-Source Multimodal AI Agent Stack: Connecting Cutting-Edge AI Models and Agent Infra',
  'https://github.com/bytedance/UI-TARS-desktop',
  'https://agent-tars.com',
  'npm',
  'UI-TARS-desktop',
  'npx -y UI-TARS-desktop',
  '{
  "mcpServers": {
    "ui-tars-desktop": {
      "command": "npx",
      "args": [
        "-y",
        "UI-TARS-desktop"
      ]
    }
  }
}',
  'stdio',
  NULL,
  39590,
  4029,
  512,
  '2026-10-09T01:29:53Z',
  64,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '6378df3b-1413-4ccf-8f76-4abbb8f9832f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/bytedance/UI-TARS-desktop'),
  'Instruction',
  'Local Operator',
  64,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '018c57d1-a5ee-45dc-aca0-a81fce76add0',
  'github.com/DayuanJiang/next-ai-draw-io',
  'next-ai-draw-io',
  'Draw and edit draw.io diagrams by chatting with an AI. Web app, desktop app, and an MCP server for Claude Code, Cursor, Codex and VS Code.',
  'https://github.com/DayuanJiang/next-ai-draw-io',
  'https://next-ai-drawio.jiang.jp/',
  'npm',
  'next-ai-draw-io',
  'npx -y next-ai-draw-io',
  '{
  "mcpServers": {
    "next-ai-draw-io": {
      "command": "npx",
      "args": [
        "-y",
        "next-ai-draw-io"
      ]
    }
  }
}',
  'stdio',
  NULL,
  36859,
  3843,
  41,
  '2026-11-10T11:10:16Z',
  259,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ea1152c3-0083-4742-9c54-9bc628bb473d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DayuanJiang/next-ai-draw-io'),
  'Platform',
  'How',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '639ea7dd-b5fe-4932-b6b6-cdd664ce9ce6',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DayuanJiang/next-ai-draw-io'),
  'Vercel',
  '[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https%3A%2F%2Fgithub.com%2FDayuanJiang%2Fnext-ai-draw-io) Set the same environment variables in the Vercel dashboard as in your `.env.local`',
  128,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e71c0287-a672-4d1e-b515-160db203eb96',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/DayuanJiang/next-ai-draw-io'),
  'Docker',
  '[Docker guide](./docs/en/docker.md)',
  70,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'cf0ea41f-82ec-4473-abcc-8f6d47f93e03',
  'github.com/github/github-mcp-server',
  'github-mcp-server',
  'GitHub''s official MCP Server',
  'https://github.com/github/github-mcp-server',
  NULL,
  'none',
  'github-mcp-server',
  NULL,
  '{
  "mcpServers": {
    "github-mcp-server": {
      "command": "github-mcp-server",
      "args": []
    }
  }
}',
  'stdio',
  NULL,
  34361,
  5322,
  444,
  '2026-11-09T18:56:03Z',
  160,
  'active',
  0,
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

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '341c9efa-f056-49c2-8a2b-8a77d22e43c1',
  'github.com/mksglu/context-mode',
  'context-mode',
  'Free, local plugin that keeps tool output out of your coding agent''s context window. Sandbox and SQLite FTS5 search, 99% fewer bytes in context. Works with Claude Code, Codex, Pi, OpenCode, Gemini CLI, Copilot CLI and 4 more agents. Zero telemetry.',
  'https://github.com/mksglu/context-mode',
  'https://contextmode.ai',
  'npm',
  'context-mode',
  'npx -y context-mode',
  '{
  "mcpServers": {
    "context-mode": {
      "command": "npx",
      "args": [
        "-y",
        "context-mode"
      ]
    }
  }
}',
  'stdio',
  NULL,
  33778,
  2312,
  25,
  '2026-11-10T03:23:18Z',
  160,
  'active',
  0,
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

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '2cbc2d1e-d38d-4500-a8ed-2812feda6db7',
  'github.com/oraios/serena',
  'serena',
  'A powerful MCP toolkit for coding, providing semantic retrieval and editing capabilities  - the IDE for your agent',
  'https://github.com/oraios/serena',
  'https://oraios.github.io/serena',
  'pypi',
  'serena',
  'uvx serena',
  '{
  "mcpServers": {
    "serena": {
      "command": "uvx",
      "args": [
        "serena"
      ]
    }
  }
}',
  'stdio',
  NULL,
  31263,
  2136,
  153,
  '2026-11-09T17:39:00Z',
  314,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '304f792f-bdf6-4715-aadb-4fa11ab38e3d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/oraios/serena'),
  'Capability',
  'Language Servers',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ab456e55-a064-400a-be02-bf9740fa2a58',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/oraios/serena'),
  'yes',
  'yes',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '04e4e50e-0fff-45b1-be50-bae7385dbee2',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/oraios/serena'),
  '--',
  'yes',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'dde3d67c-49d6-49a9-9852-2b74b64bc8c7',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/oraios/serena'),
  'rename',
  'yes (only symbols)',
  66,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2172a2e6-0a4a-4447-9604-e85cbdc9f871',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/oraios/serena'),
  'inline',
  '--',
  61,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '867b4120-14d7-4efd-a5f4-0fac6faa727e',
  'github.com/assafelovic/gpt-researcher',
  'gpt-researcher',
  'An autonomous agent that conducts deep research on any data using any LLM providers',
  'https://github.com/assafelovic/gpt-researcher',
  'https://gptr.dev',
  'pypi',
  'gpt-researcher',
  'uvx gpt-researcher',
  '{
  "mcpServers": {
    "gpt-researcher": {
      "command": "uvx",
      "args": [
        "gpt-researcher"
      ]
    }
  }
}',
  'stdio',
  NULL,
  30616,
  4207,
  15,
  '2026-11-09T15:17:21Z',
  243,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'df959e28-87e2-4ae9-b0a9-76c9bba45f0b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/assafelovic/gpt-researcher'),
  'Needs',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'c7e0d3a7-299d-4836-a2fc-f6afa6f230cb',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/assafelovic/gpt-researcher'),
  'TYPESAFE_API_KEY',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'cde51427-5109-4582-b0be-a285b37676d5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/assafelovic/gpt-researcher'),
  'nothing',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '4ff48f5c-960f-4842-a6ca-a0575483bf10',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/assafelovic/gpt-researcher'),
  'keyword',
  'embeddings',
  63,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '71440bc9-f531-4bbf-9672-623e0daa7d6d',
  'github.com/yikart/AiToEarn',
  'AiToEarn',
  'Let''s use AI to Earn!',
  'https://github.com/yikart/AiToEarn',
  'https://aitoearn.ai/',
  'npm',
  'AiToEarn',
  'npx -y AiToEarn',
  '{
  "mcpServers": {
    "aitoearn": {
      "command": "npx",
      "args": [
        "-y",
        "AiToEarn"
      ]
    }
  }
}',
  'stdio',
  NULL,
  27561,
  4591,
  6,
  '2026-11-09T09:08:45Z',
  691,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9bc88bd3-f8ae-4261-9a24-0f3ad0468d47',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/yikart/AiToEarn'),
  '2026-06-23',
  '[v2.5](https://github.com/yikart/AiToEarn/releases/tag/v2.5.0)',
  78,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '452daa93-d3f1-40c7-a899-6eed20333c54',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/yikart/AiToEarn'),
  '2026-05-21',
  '[v2.4](https://github.com/yikart/AiToEarn/releases/tag/v2.4.0)',
  78,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a972e958-6ec7-4b73-9c2f-98fa109b02f6',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/yikart/AiToEarn'),
  '2026-03-26',
  '[v2.1](https://www.aitoearn.ai/)',
  70,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'cc76bb2a-d628-4953-935c-04ce7afd73de',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/yikart/AiToEarn'),
  '2026-02-07',
  '[v1.8](https://www.aitoearn.ai/)',
  70,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2e61abda-17a5-42a8-976f-f29c4e4e83d9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/yikart/AiToEarn'),
  '2025-12-15',
  '[v1.4.3](https://github.com/yikart/AiToEarn/releases/tag/v1.4.3)',
  79,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ed5a590d-4525-4c89-b894-e158454d57c4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/yikart/AiToEarn'),
  '2025-11-28',
  '[v1.4.0](https://github.com/yikart/AiToEarn/releases/tag/v1.4.0)',
  79,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '17ee103a-640b-4cb0-b01e-1c5bfe91124b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/yikart/AiToEarn'),
  '2025-11-12',
  '[v1.3.2](https://github.com/yikart/AiToEarn/releases/tag/v1.3.2)',
  79,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '54abd1c7-b288-4a44-84d2-90f4f01e2045',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/yikart/AiToEarn'),
  '2025-09-16',
  '[v1.0.18](https://github.com/yikart/AiToEarn/releases/tag/v1.0.18)',
  79,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '982c8517-df61-4d83-94be-d4f4e02743ca',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/yikart/AiToEarn'),
  '2025-02-26',
  '[v0.1.1](https://github.com/yikart/AiToEarn/releases/tag/v0.1.1)',
  79,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'a15f5497-6c15-40d8-a371-0280ae6933bb',
  'github.com/activepieces/activepieces',
  'activepieces',
  'AI Agents & MCPs & AI Workflow Automation • (~400 MCP servers for AI agents) • AI Automation / AI Agent with MCPs • AI Workflows & AI Agents • MCPs for AI Agents',
  'https://github.com/activepieces/activepieces',
  'https://www.activepieces.com',
  'npm',
  'activepieces',
  'npx -y activepieces',
  '{
  "mcpServers": {
    "activepieces": {
      "command": "npx",
      "args": [
        "-y",
        "activepieces"
      ]
    }
  }
}',
  'stdio',
  NULL,
  25462,
  4449,
  924,
  '2026-11-10T13:08:18Z',
  160,
  'active',
  0,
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

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '56b2f442-c6f5-4316-87f2-105f11574f25',
  'github.com/pascalorg/editor',
  'editor',
  'Open-source 3D architecture software for AECO, scan-to-BIM. Agent-friendly, browser-first, MCP, CLI.',
  'https://github.com/pascalorg/editor',
  'https://editor.pascal.app',
  'npm',
  'editor',
  'npx -y editor',
  '{
  "mcpServers": {
    "editor": {
      "command": "npx",
      "args": [
        "-y",
        "editor"
      ]
    }
  }
}',
  'stdio',
  NULL,
  25427,
  3158,
  52,
  '2026-11-10T13:01:21Z',
  160,
  'active',
  0,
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

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'c5620f8b-799f-4036-bc8e-1a0b456b0142',
  'github.com/modelcontextprotocol/python-sdk',
  'python-sdk',
  'The official Python SDK for Model Context Protocol servers and clients',
  'https://github.com/modelcontextprotocol/python-sdk',
  'https://py.sdk.modelcontextprotocol.io/',
  'pypi',
  'python-sdk',
  'uvx python-sdk',
  '{
  "mcpServers": {
    "python-sdk": {
      "command": "uvx",
      "args": [
        "python-sdk"
      ]
    }
  }
}',
  'stdio',
  NULL,
  24820,
  4119,
  403,
  '2026-11-05T13:38:56Z',
  160,
  'active',
  1,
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

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '39ea401c-26d0-42e5-a161-5414b8388d35',
  'github.com/czlonkowski/n8n-mcp',
  'n8n-mcp',
  'A MCP for Claude Desktop / Claude Code / Windsurf / Cursor to build n8n workflows for you ',
  'https://github.com/czlonkowski/n8n-mcp',
  'https://www.n8n-mcp.com/',
  'npm',
  'n8n-mcp',
  'npx -y n8n-mcp',
  '{
  "mcpServers": {
    "n8n-mcp": {
      "command": "npx",
      "args": [
        "-y",
        "n8n-mcp"
      ]
    }
  }
}',
  'stdio',
  NULL,
  23235,
  3682,
  60,
  '2026-11-09T12:08:18Z',
  356,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '876173e1-0007-4c3a-8c02-52245a782840',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/czlonkowski/n8n-mcp'),
  'Documentation',
  '86% coverage from official n8n docs (including AI nodes)',
  76,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '869394cd-38ce-4d09-ad54-341118905ba0',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/czlonkowski/n8n-mcp'),
  'N8N_CF_CLIENT_ID',
  'Cloudflare Access Client ID',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '999f42c3-14b0-4d51-83a7-6737ef753c8e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/czlonkowski/n8n-mcp'),
  'N8N_CF_CLIENT_SECRET',
  'Cloudflare Access Client Secret',
  69,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'c9af3b98-af6b-4c07-8317-5f7c5156261d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/czlonkowski/n8n-mcp'),
  'N8N_MCP_ACCESS_TOKEN',
  'MCP API key from n8n Settings → Instance-level MCP → set MCP status to Enabled. This is a separate secret from `N8N_API_KEY` and should be stored the same way. The MCP endpoint is derived from `N8N_API_URL`; instances that serve MCP from a split host (`N8N_MCP_BASE_URL`) are not supported.',
  143,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'aacf42dc-da99-450b-b868-ed8389977b5d',
  'github.com/1Panel-dev/MaxKB',
  'MaxKB',
  '🔥 MaxKB is an open-source platform for building enterprise-grade agents.  强大易用的开源企业级智能体平台。',
  'https://github.com/1Panel-dev/MaxKB',
  'https://maxkb.cn',
  'pypi',
  'MaxKB',
  'uvx MaxKB',
  '{
  "mcpServers": {
    "maxkb": {
      "command": "uvx",
      "args": [
        "MaxKB"
      ]
    }
  }
}',
  'stdio',
  NULL,
  23136,
  3216,
  25,
  '2026-11-10T12:56:09Z',
  105,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ac92c02b-5775-49e3-bca1-abac2a77a2b9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/1Panel-dev/MaxKB'),
  'Model-Agnostic',
  'Supports various large models, including private models (such as DeepSeek, Llama, Qwen, etc.) and public models (like OpenAI, Claude, Gemini, MiniMax, etc.).',
  105,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'cc39b9dc-4737-44d2-b060-2f70a1341cfd',
  'github.com/Evil0ctal/Douyin_TikTok_Download_API',
  'Douyin_TikTok_Download_API',
  '🚀 自托管的抖音、TikTok、B 站数据采集与无水印视频下载 API，支持 AI agent 通过 MCP 调用与离线语音转文字，Docker 一键部署。| Self-hosted TikTok, Douyin & Bilibili scraper and no-watermark video downloader — async REST API, MCP server for AI agents, CLI and web console, plus offline speech-to-text for downloaded videos. Self-healing identity pool, PostgreSQL archive, one docker compose up.',
  'https://github.com/Evil0ctal/Douyin_TikTok_Download_API',
  'https://douyin.wtf',
  'pypi',
  'Douyin_TikTok_Download_API',
  'uvx Douyin_TikTok_Download_API',
  '{
  "mcpServers": {
    "douyin_tiktok_download_api": {
      "command": "uvx",
      "args": [
        "Douyin_TikTok_Download_API"
      ]
    }
  }
}',
  'stdio',
  NULL,
  21328,
  2961,
  4,
  '2026-11-09T13:39:03Z',
  3014,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0b44442b-aab9-4e32-b240-b458df8d4eff',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Parse',
  'a link, share text, short link, or a bare post id',
  74,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '902a2c82-05ab-4a07-ac9c-28fbc6033c46',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Archive',
  'everything parsed, so a post deleted upstream is still here',
  77,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e4960a08-e8e8-4a33-9ec8-d296da63ee3f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Download',
  'media to your own disk, in bulk by author, skipping what you have,',
  79,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9c31107f-433f-4a92-96ce-79cf30d10ae7',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Transcribe',
  'a stored video to text, offline',
  69,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0052d343-c67f-4ac9-a751-ea14c303d1ba',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Watch',
  'an author or a post and re-collect it on a timer',
  74,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2e7ce1bb-b6ca-4513-8e10-8a9d9b6cb833',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'v4',
  'v5',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a0630d24-31d8-404a-9a2b-55c7d9cca95f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Interface',
  'A single PyWebIO page',
  66,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '62f8f5ce-8c52-437c-863a-7be3d7cef6fe',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'REST',
  'REST, MCP and a CLI, all over the same service layer',
  75,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '05b54d22-2a16-48a3-a3bf-b5bb6eba6d38',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Signing',
  'X-Bogus, A_Bogus',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '1191750e-a57a-40cb-9876-1f032bf6767f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Deployment',
  '`pip install -r requirements.txt` + `python start.py`',
  76,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'bd4fd9b1-8c96-49ca-814b-685aeda18360',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Platforms',
  'Douyin, TikTok, Bilibili',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '35f8627c-1e84-4114-bdec-64ca91b00cd6',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Capability',
  'Douyin',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '12459d2c-08f3-44b9-be35-f3287d9f18a5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Bilibili',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e4daf87f-52b9-44d5-bf1a-c94c95c79352',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Comments',
  '✅',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '3fab2a94-05f7-4fe4-8bb2-0e6fb3935adf',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Followers',
  '❌',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e23ffd4a-fab3-4d00-b49e-820a24db207b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Following',
  '❌',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ee0ee490-7f71-463d-8e24-21262878e3f8',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'parse_url',
  'Fetch whatever a link points at — a post, an author, a short link, pasted share text',
  84,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e412d829-529b-4b46-94c7-9fb956c0639a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'get_content_history',
  'The recorded counter history of a post or an author, from the local database',
  82,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '44c3d2ce-e25e-4f48-8feb-2bf6231911a9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'pool_status',
  'Identity-pool and endpoint health, so an agent can tell "try later" from "broken"',
  84,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b203a1cb-4931-4680-b695-f8e3d1133e71',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'download_media',
  'Store a post''s media on this instance',
  71,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0561c3b8-0b1c-462a-a38d-f2bd9e60b68e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'transcribe_video',
  'Turn a stored video into text',
  69,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '42d8c734-12b7-4b2c-84a9-163a6197f103',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'get_task_result',
  'Collect a result that did not finish within the call',
  75,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8f1397ec-44db-4df9-916d-8a660a588640',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Service',
  'Python 3.12 · FastAPI · SQLAlchemy 2.0 (async) · Alembic · Typer · structlog',
  82,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ecdf368b-f3a2-4923-a1ef-e15a6ddd62ce',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Transport',
  'wreq (browser TLS fingerprint emulation) · httpx',
  74,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '6ea22cf9-8921-4dd6-9bdd-aa8b85331712',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Data',
  'PostgreSQL + TimescaleDB · Redis',
  70,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '3ea8bbed-058b-45f8-9c92-1ca70a99b6d5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Console',
  'React 19 · TypeScript · Vite · TanStack Query · wouter · i18next',
  79,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ae39069e-e1a0-4c79-bb65-98417dcc30f4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Downloader',
  'Go 1.23, standard library only, statically linked into a scratch image',
  80,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd2555ba6-8f46-438d-8584-6f4ecbf1222d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Transcription',
  'FunASR ONNX (Paraformer, FSMN-VAD, CT-Transformer), offline, in a container with no network route',
  88,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '61bdc462-98ba-4298-a357-e8ae275920d2',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Auth',
  'argon2id password hashing · API keys with scopes',
  74,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8f1370c7-aedb-4bd1-ae5b-97cfe415fb5a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Protocols',
  'REST (OpenAPI) · MCP (streamable-http) · CLI',
  73,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '574b6dcd-f4a6-4cc5-9a7e-1c1a66f83dda',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Tooling',
  'uv · ruff · mypy · pytest · Docker Compose',
  72,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '89fff997-1d4d-43d6-9b29-8616a699eea7',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'How',
  'Who for',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'cd4872c2-5b8d-4315-9f94-45e26262fca2',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Where',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'dbeba35c-5481-4982-965e-4176d7cdfb51',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'MCP',
  '`/mcp`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0c2ef2be-0741-45e1-9089-2db85540e46f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'CLI',
  '`dtk --help`',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd8d7aee1-e2c4-40e9-a311-b777e30ce876',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Issues',
  '[GitHub Issues](https://github.com/Evil0ctal/Douyin_TikTok_Download_API/issues) — public, keeps its history, and anyone who has hit the same thing can answer',
  105,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '03b15557-f25e-49d5-a826-0d18f79a1fae',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Email',
  '`Evil0ctal1985@gmail.com` — reaches one person; best for anything that does not belong in public',
  88,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e7bc842c-a171-4b46-bbb9-ae8bc57c07d9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Author',
  '[@Evil0ctal](https://github.com/Evil0ctal)',
  72,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '4b7bcf6f-f392-440c-b053-b04a3d3d2e1a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Network',
  'Address',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'c82b6f82-2ab6-4023-9d81-10b13172b858',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'Solana',
  '`HvtkxmDERbNXfCoojpdFAYN5mSWowjpXgedsG9eF7y9z`',
  74,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2f9f3f81-e0f6-497e-a172-31e82b6a8196',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  'TQwSM2vjcnrdRU7gY7KNp2tCgMnK33azkT',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8b2d8b3e-1fbc-405d-8701-3d9ccc520c4b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/Evil0ctal/Douyin_TikTok_Download_API'),
  '0x2f210FdfD981B59eC130370E5b1Aa8A6a06fb5Ad',
  '',
  60,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'a9ff88f7-c14d-4822-8c7e-0d0dcea6b09e',
  'github.com/modelscope/FunASR',
  'FunASR',
  'Open-source speech recognition toolkit for training, inference, streaming ASR, VAD, punctuation, speaker diarization pipelines, and OpenAI-compatible/MCP serving.',
  'https://github.com/modelscope/FunASR',
  'www.funasr.com',
  'pypi',
  'FunASR',
  'uvx FunASR',
  '{
  "mcpServers": {
    "funasr": {
      "command": "uvx",
      "args": [
        "FunASR"
      ]
    }
  }
}',
  'stdio',
  NULL,
  20991,
  2119,
  54,
  '2026-11-10T10:05:44Z',
  1699,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '79438eff-8a1a-4654-a207-ac39f415193a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'MOSS-Transcribe-Diarize',
  'brings long-form ASR, timestamps, and anonymous speaker labels to FunASR services, Docker, Kubernetes, vLLM/SGLang workflows, and FunClip. [Deploy MOSS ->](./docs/moss_transcribe_diarize.md)',
  115,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '72d8cbef-f845-4d0a-8719-be329a870c3e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'English',
  '[日本語](./README_ja.md)',
  66,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8f41cd8c-af54-4e23-ad14-e38c7fcc8fed',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'Task',
  'Checkpoint or pipeline',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '90697367-a59f-4cf8-877c-b6bd0b48d8fd',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'SenseVoiceSmall',
  'Python `AutoModel`, CPU or GPU',
  69,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a76e1732-4355-4c22-9748-d742087092dd',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'Fun-ASR-Nano',
  '`AutoModel`; split-engine `AutoModelVLLM` for the documented GPU path',
  80,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'be7d76a7-e4be-4948-aea4-5f7822dfb48c',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'Fun-ASR-MLT-Nano',
  'Python `AutoModel`',
  66,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f15be7cf-3c05-43df-b9f7-eff611d85706',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'Paraformer-zh-streaming',
  'Streaming SDK or runtime WebSocket service',
  72,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'c30b848d-b909-45fe-b0eb-ac56aa116866',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'Model',
  'Task',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '6269fe8b-fcd7-4497-b784-fe410416709e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'Params',
  'Links',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '69a6ff97-60a5-4ea4-b498-b9f4c3ffda3b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'ASR',
  'zh/en/ja + Chinese dialects and accents',
  72,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd7d53f29-f3fd-4d48-b129-977bf4cfbbd1',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  '234M',
  '[⭐](https://www.modelscope.cn/models/iic/SenseVoiceSmall) [🤗](https://huggingface.co/FunAudioLLM/SenseVoiceSmall) [GGUF](https://huggingface.co/FunAudioLLM/SenseVoiceSmall-GGUF) [paper](https://arxiv.org/abs/2407.04051)',
  123,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2a917fad-d7e8-4eef-94fc-4f1fd9bec993',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  '220M',
  '[⭐](https://www.modelscope.cn/models/iic/speech_paraformer-large-vad-punc_asr_nat-zh-cn-16k-common-vocab8404-pytorch/summary) [🤗](https://huggingface.co/funasr/paraformer-zh)',
  110,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b14bebdd-02b9-44ea-943a-e579d6dfd2ac',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'Qwen3-ASR',
  'ASR, 52 languages',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '919c370b-2fc9-44af-bf50-d93980c2b244',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'GLM-ASR-Nano',
  'ASR, 17 languages',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '12727440-7c44-4725-96e0-5ee5eca2c6bf',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'Whisper-large-v3',
  'ASR + translation',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ae8378e6-5fe1-40dd-8f65-c620fd9e715e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  '1550M',
  '[usage](examples/industrial_data_pretraining/whisper)',
  76,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9a0b56bf-d464-47d8-9024-4dcfe5e58f8e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'Whisper-large-v3-turbo',
  'ASR + translation',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0630f87a-8043-4998-926e-5c5c62ecbb66',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  '809M',
  '[usage](examples/industrial_data_pretraining/whisper)',
  76,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'dd164c88-6e2f-4ffe-8610-f9657d5f96b7',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'ct-punc',
  'Punctuation',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '11c740f1-d966-48df-8ad0-108954ab27e8',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  '290M',
  '[⭐](https://modelscope.cn/models/iic/punc_ct-transformer_cn-en-common-vocab471067-large/summary) [🤗](https://huggingface.co/funasr/ct-punc)',
  100,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'defef237-e51c-4c54-bb8f-30537017f7dd',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  'fsmn-vad',
  'VAD',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '458bf081-9ec3-401d-aa6f-9e4bcadba7e4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/modelscope/FunASR'),
  '300M',
  '[⭐](https://modelscope.cn/models/iic/emotion2vec_plus_large/summary) [🤗](https://huggingface.co/emotion2vec/emotion2vec_plus_large)',
  98,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '4ed0519a-f617-4e4d-a532-b0160a7eb34b',
  'github.com/wanshuiyin/Auto-claude-code-research-in-sleep',
  'Auto-claude-code-research-in-sleep',
  'ARIS ⚔️ (Auto-Research-In-Sleep) — Lightweight Markdown-only skills for autonomous ML research: cross-model review loops, idea discovery, and experiment automation. No framework, no lock-in — works with Claude Code, Codex, OpenClaw, or any LLM agent.',
  'https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep',
  NULL,
  'pypi',
  'Auto-claude-code-research-in-sleep',
  'uvx Auto-claude-code-research-in-sleep',
  '{
  "mcpServers": {
    "auto-claude-code-research-in-sleep": {
      "command": "uvx",
      "args": [
        "Auto-claude-code-research-in-sleep"
      ]
    }
  }
}',
  'stdio',
  NULL,
  18970,
  1537,
  74,
  '2026-11-08T10:12:54Z',
  19517,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '1960145d-5b9f-47ce-b386-bf02186e46a4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-11-04',
  '— 🔎 **Community spotlight: Absent Author** — an evidence catalog and two skills for author self-checks and reviewer screening of AI-assisted papers. [Meet the project →](#absent-author)',
  114,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '64ae5d06-6ee0-4663-9c14-4f79b4f5f199',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-11-01',
  '— ⏱️ **Goal Pulse for Codex Goals** — [HERO''s Goal Pulse](https://github.com/wanshuiyin/HERO-Anti-OverDefense/tree/main/skills/goal-pulse) keeps long Goals moving with bilingual reminders every 30 minutes. On Goal start, resume, or takeover of an active Goal, the main agent reads and enables it for ',
  216,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '28939c39-5534-4d83-b8ca-35a1a0bd3dfd',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-10-19',
  '— 🔀 **Choose reviewers inside the complete Claude Code and Codex skill packs** — use `— reviewer:` or project configuration to select Codex, Gemini/Antigravity, Grok, or Claude Code through your configured reviewer tools. See the [routing guide](skills/shared-references/reviewer-backends.md) and [C',
  282,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b025bb4a-75ff-4df5-9b99-30a5a76ee0a0',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-10-07',
  '— 🧮 **From a mathematical statement to a checked Lean proof** — new [`/lean-formalize`](skills/lean-formalize/SKILL.md) for Claude Code and [Codex](skills/skills-codex/lean-formalize/SKILL.md). Develop proof routes, connect intermediate lemmas to the original theorem, and deliver reproducible Lean ',
  242,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'dcd75252-863b-4bbe-b056-7d4bcaef9d53',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-10-05',
  '— 🔌 **New [Grok](mcp-servers/grok-exec/README.md) and [Gemini / Antigravity](mcp-servers/antigravity-exec/README.md) MCP bridges** — use your existing CLI login to read files and resume conversations from Claude Code or Codex. ([#454](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep',
  149,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '30c9e34d-b534-4c5e-8cc5-c4496ee3c235',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-09-28',
  '— ![FIX](https://img.shields.io/badge/FIX-2ea44f?style=flat-square) 📚 **Real papers stop being reported as hallucinated citations** ([#445](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/445), [#447](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/447), ',
  509,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f0bd9519-fc42-4466-b402-9b5d1a4eaadd',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-09-16',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🧩 **ARIS is a Claude Code plugin now** ([#437](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/437), thanks [@white-drizzle](https://github.com/white-drizzle)). `claude plugin marketplace add wanshuiyin/Auto-clau',
  300,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '71ff0cf8-c08c-49d4-a35e-8fcd4d3b4f89',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-09-10',
  '— ![FIX](https://img.shields.io/badge/FIX-2ea44f?style=flat-square) 🔌 **codex-cli 0.154 removed `codex mcp-server` — re-register the `codex` MCP server.** Every ARIS reviewer call went through that entry point; on 0.154+ it now opens the interactive TUI and the MCP handshake fails. ARIS ships its o',
  365,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b59de97f-2598-41cd-9a1e-a0f3c0650ced',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-09-07',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🧠 **Default reviewer is now `gpt-6-astra`.** Every reviewer call that pinned `gpt-5.6-sol` now pins `gpt-6-astra`; the two effort tiers (ultra for the seven deep audits, xhigh everywhere else) are unchanged, and so is the executor — w',
  191,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'bc1ddc02-3fc7-4785-a2c5-7eb07c1d2fe5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-09-06',
  '— ![FIX](https://img.shields.io/badge/FIX-2ea44f?style=flat-square) 🧹 **The installer stops dropping Copilot profiles into every project** ([#431](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/issues/431), thanks [@oblivion-1521](https://github.com/oblivion-1521)). Since 2026-08 ',
  275,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '52e65994-9d2b-49a6-b6af-d88ed6092128',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-09-03',
  '— ![FIX](https://img.shields.io/badge/FIX-2ea44f?style=flat-square) 📣 **Papers are launches, not progress reports** (rules adopted from [anti-defensive-writing-Skill](https://github.com/Adkid-Zephyr/anti-defensive-writing-Skill) by [@Adkid-Zephyr](https://github.com/Adkid-Zephyr) — 🌟 it). The writ',
  322,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '6910c3e2-b22a-43a6-8d08-4c9e7094aef9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-08-26',
  '— ![FIX](https://img.shields.io/badge/FIX-2ea44f?style=flat-square) 🧯 **Two over-defense leftovers** ([#425](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/425)). `/research-review` — the one reviewer prompt that never got the scope-limits block — now carries it, and its brie',
  275,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '983434cb-150a-4c53-bcac-dba613e12630',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-08-21',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🔌 **Optional HTTP reviewer fallback for when Codex MCP is unreachable** ([#413](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/413); by [@TheFlashForge](https://github.com/TheFlashForge)). Off by default; fires ',
  205,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a49cdd19-6aca-425a-b092-718698b30562',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-08-09',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🦆 **Copilot CLI defaults `/auto-review-loop` to its native rubber-duck reviewer** ([#360](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/360), closes [#258](https://github.com/wanshuiyin/Auto-claude-code-researc',
  205,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '620e46f7-d2db-4741-83e7-351f7dc65401',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-08-05',
  '— ![FIX](https://img.shields.io/badge/FIX-2ea44f?style=flat-square) 🈶 **The research wiki handles non-ASCII** ([#386](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/386), [#387](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/387); reported by [@LIMMIL7]',
  202,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '96ea769b-0bba-4079-bcb0-9804a8e6a6d1',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-08-04',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🖼️ **Upstream spotlight: [posterly](https://github.com/Chenruishuo/posterly) — the engine behind `/paper-poster-html` — shipped a major design upgrade** (MIT, by [@Chenruishuo](https://github.com/Chenruishuo); ~50 posters at this year',
  176,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'be61d119-0103-4016-9ea2-217801be3d66',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-08-03',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🧭 **`/proof-orchestrator` — Workflow 7: proof campaigns with a memory** ([#381](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/381); by [@shenmuxing](https://github.com/shenmuxing), from their [EtaSkill](https:/',
  204,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7a1ff395-acfb-4799-8024-e8024d835c9f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-07-15',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🔗 **Double-blind citation field audit** ([#371](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/371)). New `/citation-crosscheck`: two agents work blind — one reads each cited entry from the local `.bib`, one re-',
  220,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '46a6a17b-cf65-4537-a882-1ebb313977bc',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-07-14',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🐞 **[`/web-debug-search`](skills/web-debug-search/SKILL.md)** (Issue [#211](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/issues/211)). Adds a focused debugging/discovery workflow for GitHub Issues and Discussions: ',
  198,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'abb9db9a-95c6-43c2-8193-5ebdf537645e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-07-12',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🛡️ **Your paper now gets the reviewer-side forensics treatment before you submit** ([#357](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/357)). New `/integrity-forensics` skill: a SHA-pinned thin launcher runs ',
  373,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f680e47e-056f-4f63-8574-24a011c458a8',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-07-10',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🧠 **Reviewer default is now GPT-5.6-Sol; deep audits think at the new `ultra` level** ([#354](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/354)). codex-cli 0.144.1 added `max`/`ultra` reasoning above `xhigh`; ',
  329,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '81de8d40-3e7c-4351-993d-b55c4521f56d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-07-03',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🧬 **Three small updates adapted from Anthropic''s Claude Science skills** ([#339](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/339), [#340](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/',
  309,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd8a514af-8655-4f8f-ab8e-6a3d2c7d5625',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-07-02',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🔁 **Ideas from Karpathy''s LOOPS.md, brought into ARIS** ([#333](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/333)–[#337](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/337)). Reviewers n',
  297,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '1fc4be7b-6ae1-409b-8de7-3374f0a8a340',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-06-20',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 📚 **Research wiki: all four node layers now have deterministic writers — fixes "re-generated ideas not recorded"** ([#305](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/305), [#306](https://github.com/wanshuiyi',
  470,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ea5e6678-8ee6-46e0-96f4-163f87fa0b0b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-06-19',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🛰 **Overnight loops can now notice when they die or get stuck** ([#300](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/300), [#301](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/301), [#3',
  337,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ef9537e7-0822-4057-a680-a7b06863cf5e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-06-07',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🖼️ **[`/paper-poster-html`](skills/paper-poster-html/SKILL.md) is now the default poster pipeline; the old LaTeX [`/paper-poster`](skills/paper-poster/SKILL.md) is retired.** It builds the poster as one HTML/CSS file at the venue''s re',
  285,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '527db05c-bcb6-4f9a-a8d4-0213c4bcb3bf',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-05-31',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🤝 **Two community tools worth a look.** [Claude Fleet](https://github.com/tianyilt/claude-fleet) ([@tianyilt](https://github.com/tianyilt)) is a local read-only dashboard for keeping track of many Claude Code / Codex windows at once. ',
  237,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0a10cbfb-0d74-4360-aefd-0b6318970cbc',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-05-29',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) ⚙️ **ultracode-native convention layer — fan out for breadth on any runtime tier, keep the cross-model jury sacred**. Three new [`shared-references`](skills/shared-references/) docs decouple *breadth* from *verdict*: [`fan-out-pattern.',
  423,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '54a0425b-6557-465c-af41-4126d988fecc',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-05-28',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 📝 **First blog shipped**: [A Survey on Continuous DLM (2026 H1, 6 papers)](https://wanshuiyin.github.io/ARIS-in-AI-Offer/blogs/continuous_dlm_representation_perspective.html) — long-form bilingual technical survey by Ruofeng Yang (SJT',
  308,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8bc6b807-cb5a-49dd-840e-2210c01d2367',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-05-26',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🌐 **HTML auto-emission activated at 8 workflow checkpoints**. `/idea-discovery`, `/auto-review-loop`, `/research-pipeline`, `/kill-argument`, `/proof-checker`, `/paper-claim-audit`, `/citation-audit`, `/rebuttal` now auto-render their',
  242,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '1b35d0cc-c8ad-4619-a0e2-cb35f2914435',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-05-17',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🐙 **[GitHub Copilot CLI adaptation](docs/COPILOT_CLI_ADAPTATION.md)** — native `SKILL.md` + MCP support, no skill mirror needed. Installer (`install_aris_copilot.sh`) + smart-updater + 13-test suite. Community contribution by [@Earend',
  256,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f69506fc-1b16-4595-9bfe-7249c1efa691',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-05-14',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🩹 **`/paper-plan` + `/paper-write` learn `GAP_REPORT.md` + `<!-- DATA_NEEDED -->` discipline** ([#217](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/issues/217)). When `— style-ref:` is set and the user''s project ha',
  354,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '331b91ab-4fca-424e-a746-b24ff387b17b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-05-13',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🔍 **[`tools/verify_papers.py`](tools/verify_papers.py) + Pre-Search Verification Protocol — anti-hallucination filter for literature-facing skills**. New helper does 3-layer fallback verification (arXiv batch API up to 40 IDs/request ',
  655,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b102bfd1-fa5a-4686-adea-431c60e270c3',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-05-06',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🎤 **[`/paper-talk`](skills/paper-talk/SKILL.md) workflow + [`/slides-polish`](skills/slides-polish/SKILL.md) skill — end-to-end conference talk pipeline**. `/paper-talk` orchestrates paper → slide outline → Beamer + PPTX → per-page po',
  469,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b9312c63-eed1-46fd-8924-b6066322b1c5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-05-05',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🔁 **`/resubmit-pipeline` — Workflow 5: text-only resubmit across venues** ([#208](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/208)). Port a polished paper from one venue to another under hard constraints (no ',
  442,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'bca42cb6-6b74-44b0-88d6-568360711387',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-05-04',
  '— ![FIX](https://img.shields.io/badge/FIX-orange?style=flat-square) 🪲 **`/research-wiki` and 8 caller skills now resolve helper via fallback chain** ([#204](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/204)). Bug: after `bash tools/install_aris.sh` the helper lives at `.ari',
  328,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ea3343d6-2c2d-49c9-8feb-38756783f953',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-05-03',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🎨 **Opt-in `— style-ref: <source>` for writer-side skills** ([#202](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/202)). `/paper-{plan,write,writing,illustration,poster,slides}`, `/grant-proposal`, and `/auto-p',
  488,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8fd99ff3-77df-40de-b597-e608931ccb83',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-05-02',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🪨 **Community spotlight: [rosetta](https://github.com/SyntaxSmith/rosetta)** by [@SyntaxSmith](https://github.com/SyntaxSmith). Programmatic access to **ChatGPT Pro / `gpt-5.5-pro` / DeepResearch** from Node, via Chrome CDP Fetch inte',
  250,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8378f408-cd49-45aa-9371-2e67bd3c0b54',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-05-01',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🔍 **Gemini + OpenAlex literature sources for `/research-lit`** ([#175](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/175), community contribution by [@stdAri](https://github.com/stdAri)). Two opt-in sources: [`',
  294,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '84e4fbae-8192-453c-8c77-dbb8f4cb8a5d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-04-30',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 📝 **`/rebuttal` per-reviewer thread mode + transferable patterns** ([SKILL.md](skills/rebuttal/SKILL.md)). Adds `VENUE_MODE` (`single_document` | `per_reviewer_thread`) for OpenReview-style venues, `reviewer_priority: pivotal` routing',
  227,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a40ee2cf-31cb-424c-a58d-dbcdcd8c3dd5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-04-24',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 🎨 **[`/paper-illustration-image2`](skills/paper-illustration-image2/SKILL.md)** — Codex-native image generation as Phase 2b illustration backend ([#166](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep/pull/166), commu',
  299,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a1037e65-6acc-4e4e-8720-0858ff7ecaf0',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-04-21',
  '— ![NEW](https://img.shields.io/badge/NEW-red?style=flat-square) 📚 **Research Wiki ingest actually works now** ([`research_wiki.py`](tools/research_wiki.py), [`/research-wiki`](skills/research-wiki/SKILL.md)). Fixes user-reported bug where `/research-wiki init` left `papers/` empty forever (`ingest',
  280,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7efdbb97-741e-43d8-ab14-4eda8514c00e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-04-20',
  '— 🩹 **Project install: flat layout + manifest tracking** — fixes a real bug where the previous nested install (`.claude/skills/aris/`) hid skills from Claude Code''s slash-command discovery (CC only scans one directory level). Anyone who ran `install_aris.sh` before this date was silently affected. ',
  384,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7ca3d7bd-3f0a-4de5-b3cc-8668c64a5d66',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-04-19',
  '— 🔗 **[`/overleaf-sync`](skills/overleaf-sync/SKILL.md)** — two-way bridge between local ARIS paper directory and an Overleaf project via the official **Overleaf Git bridge** (Premium). Lets collaborators keep editing in the Overleaf web UI while ARIS audit/edit pipelines (`/paper-claim-audit`, `/c',
  296,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '222bf7c6-dca6-4319-bf4a-34f654607725',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-04-17',
  '— 🔀 **`/experiment-queue` integrated into Workflow 1.5 + research-pipeline** — `experiment-bridge` Phase 4 Deploy now auto-routes by milestone job count: ≤5 jobs → `/run-experiment`, ≥10 jobs or phase dependencies → `/experiment-queue` (with OOM retry, stale-screen cleanup, wave-transition gating, ',
  213,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0e2937ec-5fe3-4d51-a188-eadcfd7d49ed',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-04-16',
  '— 🎨 **[`/figure-spec`](skills/figure-spec/SKILL.md)** — deterministic JSON→SVG renderer packaged as a first-class skill. Preferred default for architecture/workflow/pipeline/audit-cascade figures in papers. Shape-aware edge clipping (rect/circle/ellipse/diamond), self-loops, curved edges, multi-lin',
  227,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e4248ada-da89-410c-a396-009a63f3f69e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-04-15',
  '— 🛡️ **Paper Writing Pipeline Hardening** — 10 empirically-motivated patches from a real NeurIPS run. `REVIEWER_BIAS_GUARD=true`: every review round uses a fresh thread (codex-reply inflated 3→8/10). Reviewer Independence Protocol: no fix summaries to reviewer. Step 4.5 Restatement Regression Test:',
  315,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '1952e423-cdc7-447e-b6b3-665e0e19e78e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-04-14',
  '— 📋 **[`/paper-claim-audit`](skills/paper-claim-audit/SKILL.md)** — zero-context paper-to-evidence verification. Fresh reviewer with NO prior context compares every number in the paper against raw result files. Catches rounding inflation, best-seed cherry-pick, config mismatch, delta errors, scope ',
  266,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b5dda88c-73cb-4685-9d35-ee7941d787c3',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-04-13',
  '— 🧿 **[GPT-5.4 Pro via Oracle](skills/shared-references/reviewer-routing.md)** — `— reviewer: oracle-pro` on any skill for the strongest available reviewer. API mode (fast) or browser mode (free). Supported on: `/research-review`, `/auto-review-loop`, `/experiment-audit`, `/proof-checker`, `/rebutt',
  186,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '167d19dd-6e15-4b79-8000-abd130233ccb',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-04-10',
  '— ⚡ **[Effort Levels](skills/shared-references/effort-contract.md)** — `— effort: lite | balanced | max | beast`. Controls work intensity across all skills: papers found, ideas generated, review rounds, writing depth. Codex reasoning stays `xhigh` always. `beast` = every knob to maximum for top-venu',
  172,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5d2ce7f1-72c4-40ba-9c15-b7f5810a23a4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-04-08',
  '— 📚 **[`/research-wiki`](skills/research-wiki/SKILL.md)** — persistent research knowledge base inspired by [Karpathy''s LLM Wiki](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f). Accumulates papers, ideas, experiments, and claims across the entire research lifecycle with typed rel',
  221,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '685bba8c-39af-4711-9c9d-0b627c06af6f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-04-05',
  '— 🧬 **[`/meta-optimize`](skills/meta-optimize/SKILL.md)** — outer-loop harness optimization for ARIS. Passively logs skill invocations, tool calls, failures, and parameter overrides via [Claude Code hooks](templates/claude-hooks/meta_logging.json). Run `/meta-optimize` to analyze accumulated usage ',
  198,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '64114b7d-8627-4d3f-9324-b83722de174d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-04-04',
  '— 🔧 **Codex Plugin deep integration** — `/codex:rescue` now auto-invoked when experiments fail (Workflow 1.5) or LaTeX won''t compile (Workflow 3). GPT independently diagnoses the bug before Claude retries — two AI debuggers are better than one. Optional: `codex exec` powers nightmare review, `/code',
  168,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'db4c9220-a794-4390-87a7-a222f2e882e9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-04-03',
  '— ☁️ **[Modal serverless GPU](skills/serverless-modal/SKILL.md)** — no GPU? `gpu: modal` in CLAUDE.md, one command (`modal run launcher.py`), no SSH, no Docker, auto scale-to-zero. **$30/month free tier** — enough to try ARIS experiments without any hardware. `pip install modal && modal setup` and g',
  168,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '53da072d-3f0f-47cd-864d-cd7b9bdba4c7',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-03-30',
  '— 🔥 **Auto-debug & exhaust-before-surrender** — experiment-bridge auto-diagnoses failures (OOM, import, CUDA, NaN) and retries up to 3×. Inspired by [PUA](https://github.com/tanweai/pua)',
  114,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a6efabdb-4708-4618-a07f-94014e48c496',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-03-27',
  '— 📄 **IEEE venue support** (9 families). 🔎 **[Semantic Scholar](skills/semantic-scholar/SKILL.md)**. By [@ypd666](https://github.com/ypd666)',
  101,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '00ffa660-54c1-4624-b54e-46b61823d335',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-03-26',
  '— 📄 **Document-based input** — `RESEARCH_BRIEF.md` auto-detect',
  78,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '69aa9ffd-6533-489f-9c93-2fdcef109acd',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-03-24',
  '— 📝 **[Workflow 4: `/rebuttal`](skills/rebuttal/SKILL.md)** — 7-phase pipeline, 3 safety gates',
  88,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ee5c7037-a742-4eb6-8d5f-c57cc0096166',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-03-23',
  '— 🔧 `/training-check`, `/result-to-claim`, `/ablation-planner` integrated. 📦 `compact` mode. By [@JingxuanKang](https://github.com/JingxuanKang) & [@couragec](https://github.com/couragec)',
  114,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0894d7c4-112f-41ff-9eb2-b257a26c87ab',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-03-22',
  '— 📋 **[Templates](templates/)** — input templates for every workflow. 📄 **7 venue templates** — CVPR, ACL, AAAI, ACM MM added. 🛡️ **Anti-hallucination fix** — Workflow 2 enforces DBLP → CrossRef → [VERIFY]. 🔗 **`base repo`** — clone a GitHub repo as base codebase (`— base repo: https://github.co',
  150,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd86cd928-3985-4f1d-a26c-bb084795358f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-03-20',
  '— 🚀 **[Antigravity adaptation guide](docs/ANTIGRAVITY_ADAPTATION.md)** — use ARIS skills in [Google Antigravity](https://antigravity.google/) (agent-first IDE). Community contribution by [@PeppaPigw](https://github.com/PeppaPigw)',
  126,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ff5eec67-db97-4180-b6df-c50509542538',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-03-19',
  '— 🖼️ **[`paper-poster`](skills/paper-poster/SKILL.md)** — Conference poster. Community contribution by [@dengzhe-hou](https://github.com/dengzhe-hou)',
  103,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0d67ce11-1087-4de0-8cb9-6cc3e1c34f86',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-03-18',
  '— 🎤 `paper-slides` + 🔁 Codex+Claude bridge + 🖱️ Cursor guide + 🤖 Codex CLI skills + 📝 `grant-proposal` + 🎨 `paper-illustration` (Gemini) + 📊 CitationClaw',
  106,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e6f552c8-4c7d-4908-8a2b-648c9d43f706',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-03-17',
  '— 🔧 Git code sync + 🆓 ModelScope guide + parameter pass-through',
  79,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5138d598-6c57-4ad7-98c0-e99164554431',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-03-16',
  '— 🔬 **[`research-refine`](skills/research-refine/SKILL.md)** + [`experiment-plan`](skills/experiment-plan/SKILL.md) — turn vague ideas into problem-anchored proposals with claim-driven experiment roadmaps. Now integrated into Workflow 1 (`/idea-discovery`). Community contribution by [@zjYao36](http',
  153,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5418894f-9ba7-4a37-aa8b-d561116de16a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-03-15',
  '— 🔀 **Bring your own model!** [Any OpenAI-compatible API](#alternative-model-combinations) now works as reviewer via [`llm-chat`](mcp-servers/llm-chat/) MCP server. GLM, MiniMax, Kimi, LongCat, DeepSeek all tested — **zero Claude or OpenAI API needed**',
  133,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e6d01e7f-760b-40c7-b59d-48a8c33e0908',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-03-14',
  '— 📱 [Feishu/Lark integration](docs/integrations/FEISHU.md): three modes (off/push/interactive), mobile notifications for experiments, reviews, and checkpoints',
  106,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e53d8243-32ef-493d-bd29-b1333db410da',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-03-13',
  '— 🛑 Human-in-the-loop: configurable `AUTO_PROCEED` checkpoints across all workflows. Full autopilot or step-by-step approval',
  96,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '33376aa7-bf12-4224-ba55-b1df3781e2a3',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  '2026-03-12',
  '— 🔗 [Zotero](docs/integrations/ZOTERO.md) + [Obsidian](docs/integrations/OBSIDIAN.md) + local PDFs + arXiv/Scholar: multi-source literature search with cross-model novelty verification',
  113,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'feb5c822-f004-4a60-927b-b18c5c47c29a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'Parameter',
  'Default',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'bc997b46-9491-4f78-82c8-715fae1c7b8d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'venue',
  '`ICML`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9ab4a2a9-b7f5-4da4-ba37-6ce4ba40189b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'false',
  'Stop after parsing + strategy (Phase 0-3). See what reviewers want before drafting',
  84,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ea7478a2-a7c0-498a-bc66-1c85054728a9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'balanced',
  'max',
  61,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd0baf027-df2d-4884-9da8-2c8d9a8dd1d6',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'AUTO_PROCEED',
  '`true`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e0ce2de7-5b89-42e7-ab91-a241c451b836',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'sources',
  '`all`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '6abb3c62-3548-4ee2-a194-05b6e599740c',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'DBLP_BIBTEX',
  '`true`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '28681299-f708-4610-88a3-56a4df874093',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'true',
  'GPT-6-Astra xhigh reviews experiment code before GPU deployment. Set `false` to skip',
  84,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9af61e83-a2de-4eb0-b85b-02f809c8c40b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'wandb',
  '`false`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd49607c3-033f-4be2-884a-60e5e5675ddf',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'illustration',
  '`gemini`',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '54c393c8-a4ad-4639-aaab-df21aabe8cdf',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'gpu',
  '`local`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '11e2b155-95c8-44c6-9412-1d90ffee7758',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'compact',
  '`false`',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd8538e20-6979-4264-b297-0b6cf64df170',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'effort',
  '`balanced`',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7e9ceeab-0d78-41b2-ad63-19515eb7b3b0',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'reviewer',
  'auto',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'aecacf0d-652d-48ab-8638-a897a3a2a8a1',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'difficulty',
  '`medium`',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '34f42285-ea43-403e-883b-29876c8b70f2',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'Round',
  'Score',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f047e47f-1c07-4df6-a86a-1b8072d61277',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'Initial',
  '5.0/10',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '864c9426-87ad-481a-8a13-da3ebe8f49c4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'Paper',
  'AI-review signal',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f5fcb945-eeeb-441c-bf4c-fa58fde32bb0',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'Notes',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '1ae9f601-3ebb-4e2c-a62f-db558b58c6f0',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'General',
  'Turn a vague idea into a problem-anchored, implementation-oriented method proposal. Best inserted between `/idea-discovery` and `/auto-review-loop`',
  102,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '09b4264e-2a45-4fe1-9cad-aab4c03e47e5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'No',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '93866933-f2cd-4af7-923d-5d8f8c040e66',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'Yes',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9afc3795-ca6d-411f-8472-46ff455964dd',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'Systems',
  'Paragraph-level blueprint for 10-12 page systems papers (OSDI/SOSP/ASPLOS/NSDI/EuroSys) — page allocation, writing patterns, self-check',
  99,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '4e1ddafa-6d9d-4622-9925-7e49622508ed',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'Reproducibility',
  'Records an agent run (Claude Code, Codex, OpenClaw, goose) and replays it offline, or forks it from any step onto a different model — so an overnight loop that went wrong can be re-examined without re-running it. Note: the trace stores the full request/response bytes, prompts and keys included — kee',
  161,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '92b32df6-91ac-40d2-a43d-34df840fb144',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'Education',
  'Convert research papers (PDF/LaTeX) into interactive six-module HTML courses with formula breakdowns, literature timelines, quizzes, and glossary tooltips — single bundled file, no server needed',
  116,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b8cb98a0-5545-4126-b65b-0c8075a84b9f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'Level',
  'What changes',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '6631dcf9-5cb7-4c73-b2ff-c682a443f1a1',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'hard',
  '+ Reviewer Memory (GPT tracks suspicions across rounds) + Debate Protocol (Claude rebuts, GPT rules)',
  89,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '3ecd2ade-cf96-450e-82c0-13c5f144fb99',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'nightmare',
  '+ GPT reads repo directly via `codex exec` (Claude can''t filter what it sees) + adversarial verification',
  90,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b0d3e2e8-51cd-4e5d-a549-18db5b01b901',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'Baseline',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0c5cf1a0-2b8f-401f-90c3-c5ded169abdf',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'When',
  'What happens',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9b3718af-98dc-4aa2-b1ff-ee81c902c9b4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'Entity',
  'What it stores',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '96a92041-ce55-4640-8f1c-d8306a2084c8',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'Component',
  'Example',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '89cb2e79-413e-4705-bc89-804d2a55ff74',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'Skill',
  'Workflow',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '4328b253-47e4-4fe3-bf90-0d73413f9d3c',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/wanshuiyin/Auto-claude-code-research-in-sleep'),
  'Option',
  'Saves',
  62,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'bd94d187-564c-45ad-9148-102639c0e358',
  'github.com/nukeop/nuclear',
  'nuclear',
  'Streaming music player that finds free music for you',
  'https://github.com/nukeop/nuclear',
  'https://nuclearplayer.com',
  'npm',
  'nuclear',
  'npx -y nuclear',
  '{
  "mcpServers": {
    "nuclear": {
      "command": "npx",
      "args": [
        "-y",
        "nuclear"
      ]
    }
  }
}',
  'stdio',
  NULL,
  18914,
  1357,
  7,
  '2026-11-10T01:41:34Z',
  454,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '6f503f17-ed1a-43a2-90f6-354e06d2008c',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/nukeop/nuclear'),
  'Favorites',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd5e3ecfb-80bd-4398-a915-67f32d91cec7',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/nukeop/nuclear'),
  'Playlists',
  'Playlist',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9ea8ca6e-97c2-48f0-9698-f2cf803eb10e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/nukeop/nuclear'),
  'Preferences',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '187478db-ef9b-4dcc-b4a9-f4d85f7d715e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/nukeop/nuclear'),
  'Platform',
  'Formats',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a800847d-3984-4352-adee-07d2a07cd151',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/nukeop/nuclear'),
  'Windows',
  '`.exe` installer, `.msi`',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9fc251ea-1e04-44ce-96a7-1e63a31a23b5',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/nukeop/nuclear'),
  'macOS',
  '`.dmg` (Apple Silicon and Intel)',
  70,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ae4aaa31-29e7-4258-95ce-47509f60dec9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/nukeop/nuclear'),
  'Linux',
  '`.AppImage`, `.deb`, `.rpm`, `.flatpak`',
  72,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '12dab1c2-3999-4d22-a0b5-4363aa34aff4',
  'github.com/xerj-org/xerj',
  'xerj',
  'AI search engine and MCP server for bots and agents. One Rust binary indexes code, docs, logs, JSONL/CSV and PDFs for BM25 full-text, vector and hybrid search, code search without grep, agent memory and RAG. Elasticsearch-compatible API; Corpus Hub serves hundreds of reference memory corpora.',
  'https://github.com/xerj-org/xerj',
  'https://xerj.org',
  'none',
  'xerj',
  NULL,
  '{
  "mcpServers": {
    "xerj": {
      "command": "xerj",
      "args": []
    }
  }
}',
  'stdio',
  NULL,
  18734,
  1375,
  170,
  '2026-11-10T12:31:01Z',
  1902,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b2309115-4bc7-42c8-8e92-4d29b83e7ac4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'cost',
  'solved',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '1b6484ca-a316-4740-af31-2f2d1f613b07',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'XERJ',
  '9,982',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f18018a0-8cd4-410c-be89-41d91da657bd',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'Client',
  'Config file',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'bc4f7f68-74ff-4c75-9867-7b15a6ef2b57',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'Note',
  'Tested',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '22f627a1-b177-4448-8181-5c5468b06486',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'OpenCode',
  '`opencode.json` in the project, or `~/.config/opencode/opencode.json`',
  80,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '814e0a72-c79d-4443-b5d8-fb852f16832b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'tested',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '152d939a-d321-4930-a33e-63ffe52d909b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'mcpServers',
  '`--` before the command is recommended; `xerj mcp` also registers without it',
  82,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '58de40df-c508-47f7-89cd-846bfcfc91e7',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'Cursor',
  '`.cursor/mcp.json` in the project, or `~/.cursor/mcp.json`',
  77,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b8a309ea-5acd-4893-95a0-cbc5897284e4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'untested',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '295a8492-7582-4c20-8f08-c7d639e85c96',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'servers',
  'needs `"type": "stdio"`; the portable `.mcp.json` uses `mcpServers`',
  80,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a3d63b8c-4264-48af-a0ef-fa93262e2398',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'Windsurf',
  '`%APPDATA%\devin\mcp_config.json`, `~/.config/devin/mcp_config.json`',
  80,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f64bc82b-30b7-4237-aef9-12870ff252db',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'Cline',
  '`~/.cline/data/settings/cline_mcp_settings.json` (CLI); the IDE opens it from MCP Servers > Configure',
  89,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '02868bc4-6409-4296-a20e-f241da841d4f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'mcp',
  'one command array, like OpenCode',
  70,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e6297c15-0907-4210-a0e4-f969972e0c2e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'Continue',
  '`~/.continue/config.yaml`, or any file in `.continue/mcpServers/`',
  79,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8c5447b0-40ac-45e1-80b7-7112545f82cc',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'context_servers',
  'the key is not `mcpServers`',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'bd543919-962d-422c-80bb-2b9c5bef5ce1',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'Junie',
  '`.junie/mcp/mcp.json` in the project, `~/.junie/mcp/mcp.json` user',
  79,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '3d5b1fd5-6df5-45c8-b04a-08df7f2cc317',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'extensions',
  '`cmd`, not `command`, and YAML',
  69,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '4d704140-2c22-42c4-a8d9-5744af5d4655',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'Kiro',
  '`.kiro/settings/mcp.json` in the workspace, `~/.kiro/settings/mcp.json` user',
  82,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e71cba4a-d86a-409c-9416-cf361f8b691b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'OpenClaw',
  '`~/.openclaw/openclaw.json` (JSON5)',
  70,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ddab15c5-d0be-4485-8c72-248592791999',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'xerj_search',
  'keyword search over an index, from plain words (`query`) or an ES query-DSL clause (`query_dsl`)',
  88,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5485c900-40cf-40da-94df-976679660126',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'xerj_semantic_search',
  'recall by meaning over a `semantic_text` field, the query embedded server-side (default embedder is lexical feature-hashing, not neural, unless the node runs `--embed-mode neural`)',
  112,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e1b2d6df-e0fb-4c46-94da-8107d3158c3e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'xerj_vector_search',
  'kNN over a `dense_vector` field',
  69,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'ba671351-60f1-4ce0-9f8e-46df9b74f8c1',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'xerj_hybrid_search',
  'RRF or linear fusion of sub-queries',
  70,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '715f56d3-5e01-4443-8d97-0af72ae361fe',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'xerj_plan',
  'a plain-words filter in, validated query DSL out (`POST /_ask`; deterministic and rule-based, not an LLM)',
  90,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'c5f8dd7c-e75e-4817-bf61-f0d27ccc8915',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xerj-org/xerj'),
  'xerj_sources',
  'list, inspect, connect or delete live database sources on the node (`/_xerj/sources`: Postgres snapshot, then logical replication)',
  98,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '5fbc6eb5-c209-43c4-a7f4-6812dfe7f845',
  'github.com/microsoft/mcp-for-beginners',
  'mcp-for-beginners',
  'This open-source curriculum introduces the fundamentals of Model Context Protocol (MCP) through real-world, cross-language examples in .NET, Java, TypeScript, JavaScript, Rust and Python. Designed for developers, it focuses on practical techniques for building modular, scalable, and secure AI workflows from session setup to service orchestration.',
  'https://github.com/microsoft/mcp-for-beginners',
  NULL,
  'none',
  'mcp-for-beginners',
  NULL,
  '{
  "mcpServers": {
    "for-beginners": {
      "command": "mcp-for-beginners",
      "args": []
    }
  }
}',
  'stdio',
  NULL,
  17633,
  5683,
  25,
  '2026-11-02T03:13:47Z',
  2092,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a810f661-6990-45c9-ac00-180da8dc2045',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Module',
  'Topic',
  62,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '6b4cc4bc-1ddc-4c7c-826b-05234fca6c0a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Link',
  '',
  60,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0b03f6f1-c327-4c1f-8eb2-4d15dc609928',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  '00',
  'Introduction to MCP',
  66,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'be2787f5-3852-4e43-87d0-ec84481ff773',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  '01',
  'Core Concepts Explained',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '718d540b-2b0c-4546-a6a6-8e3df23cacc7',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  '02',
  'Security in MCP',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '78f6feee-65b4-460e-be75-9e65ce36de4f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  '03',
  'Getting Started with MCP',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5233c72c-6f8c-4336-8195-e7eec83ad618',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Testing',
  'Test your MCP server implementation',
  70,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '194ce0e6-eca7-4193-afb5-4c70450c4282',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Deployment',
  'Deploy MCP servers to production',
  70,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '041580ac-faef-42a8-be3f-fb99b8a64c87',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Sampling',
  'Use sampling to collaborate with the client',
  73,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '3dbeb36d-3315-44d1-bd1e-405f97881dfe',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  '04',
  'Practical Implementation',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '40ceeebf-56a0-4099-8ec0-64c112cbada2',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Pagination',
  'Handle large result sets with cursor-based pagination',
  76,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2467f355-9f9e-44f7-8798-09edce4a30d8',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  '05',
  'Advanced Topics in MCP',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '4d59a74b-dcb0-4d68-b43f-75652e737766',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Multi-modality',
  'Working with multiple modalities',
  70,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '825cb96c-cc79-4e38-a2a3-5c957b98fc9a',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Routing',
  'MCP routing strategies',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'c5681d1e-0ab7-4c47-9f32-64721573cec8',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Scaling',
  'Scale MCP implementations',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '255a3dab-0c41-46d8-8273-abb400c58b3c',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Security',
  'Advanced security considerations',
  70,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2822f141-62bf-418f-b576-8c0876da139e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  '06',
  'Community Contributions',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a7772a1c-68f8-489d-8264-1342e91c26b4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  '07',
  'Insights from Early Adoption',
  68,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e9d92192-7104-4a70-9a0f-00ad01e7ac1d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  '08',
  'Best Practices for MCP',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '37f4cb0a-46d8-4235-b27c-65a9603b1396',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  '09',
  'MCP Case Studies',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '555eb5c9-78cd-445a-b351-77e51a46202e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  '10',
  'Hands-on Workshop',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '15165756-c578-4bd4-a1a4-074829611c55',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  '11',
  'MCP Server Database Integration',
  69,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8380f0c8-772e-4659-bd28-859e93c8dd1e',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Introduction',
  'Overview of MCP with database integration and retail analytics use case',
  81,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '099ddda2-7961-486e-afe5-5b07248bfd10',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Monitoring',
  'Application Insights, logging, performance monitoring',
  76,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '66ea8ca4-aba9-480e-98c1-5a79892cd981',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Tooling',
  'MCP usage in Copilot App',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '72a8199f-80cb-4ada-9950-fa5faf62cb64',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Language',
  'Description',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '775a73cd-27b0-4652-8300-3da0de290bdd',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Java',
  'MCP Calculator',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '06063d03-cfaf-4642-b378-3def05df8278',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'JavaScript',
  'MCP Demo',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0979eb5a-d2d7-4964-b07d-7b10d09c8932',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Python',
  'MCP Server',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f06da77d-482c-489c-a89e-0d6338761b7f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'TypeScript',
  'MCP Example',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f74084c5-f6c8-4600-90e3-7306b325bc48',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/microsoft/mcp-for-beginners'),
  'Rust',
  'MCP Example',
  64,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'e051378a-c5c3-4e9f-9fe1-edd3790e140d',
  'github.com/xpzouying/xiaohongshu-mcp',
  'xiaohongshu-mcp',
  'MCP for xiaohongshu.com',
  'https://github.com/xpzouying/xiaohongshu-mcp',
  'https://www.haha.ai/xiaohongshu-mcp',
  'none',
  'xiaohongshu-mcp',
  NULL,
  '{
  "mcpServers": {
    "xiaohongshu-mcp": {
      "command": "xiaohongshu-mcp",
      "args": []
    }
  }
}',
  'stdio',
  NULL,
  17057,
  2508,
  114,
  '2026-11-09T04:35:53Z',
  2117,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7f6a6ebb-c49f-4a42-8cb9-4a5f845e6193',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'url',
  'MCP 服务地址',
  63,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b8fdaf0b-b5b4-4ed1-afdd-c94c4233ecbc',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'type',
  '使用 `streamableHttp` 类型以获得更好的性能',
  69,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'fc5edca9-fc24-448f-9c52-3333f8b951d9',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'autoApprove',
  '可配置自动批准的工具列表（留空表示手动批准）',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '94894278-2546-431a-8135-153a9420009b',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'disabled',
  '设置为 `false` 启用此 MCP 服务',
  67,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '5ed2df2b-fe0e-46be-8059-6380d8dee926',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'check_login_status',
  '检查小红书登录状态（无参数）',
  64,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd414a119-7115-4241-9135-103aa047f5e0',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'get_login_qrcode',
  '获取登录二维码，返回 Base64 图片和超时时间（无参数）',
  69,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '88e22925-2442-4afd-be7c-48f89d831967',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'delete_cookies',
  '删除 cookies 文件，重置登录状态，删除后需要重新登录（无参数）',
  70,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '578353bc-c562-4abb-8762-1b7a01094d3d',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'publish_content',
  '发布图文内容到小红书（必需：title, content, images）',
  71,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7c7150e4-2d87-4192-bad0-d9cf17bbfe53',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'publish_with_video',
  '发布视频内容到小红书（必需：title, content, video）',
  71,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '6b16317d-c4e9-4402-9278-3d9774793788',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'list_feeds',
  '获取小红书首页推荐列表（无参数）',
  65,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd4ddd3a7-72de-43b6-9a9b-08d4a726c7b4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'search_feeds',
  '搜索小红书内容（必需：keyword）',
  66,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '7062c044-4201-4850-90cd-ccf02273d59f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'get_feed_detail',
  '获取帖子详情，包括互动数据和评论（必需：feed_id, xsec_token）',
  72,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '67d8a74d-c734-4c49-a0fa-f68fc06d08fa',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'post_comment_to_feed',
  '发表评论到小红书帖子（必需：feed_id, xsec_token, content）',
  73,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '1a1775f3-384d-47d2-adb5-a6e8f8404fe0',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'reply_comment_in_feed',
  '回复笔记下的指定评论（必需：feed_id, xsec_token, content，以及 comment_id 或 user_id 至少一个）',
  81,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd3ed9850-17a8-4857-a4ca-f2dc6f85cf26',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'like_feed',
  '点赞/取消点赞（必需：feed_id, xsec_token）',
  69,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '21581c8b-125b-4f15-8209-b19761a12ba4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'favorite_feed',
  '收藏/取消收藏（必需：feed_id, xsec_token）',
  69,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '4b5ba352-d205-40b0-a3ae-f2360681c8b4',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'user_profile',
  '获取用户个人主页信息（必需：user_id, xsec_token）',
  70,
  'readme'
);

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8f9b06a1-cf9d-4668-ba7e-1e4dcfcf2998',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/xpzouying/xiaohongshu-mcp'),
  'normal',
  '`fast`，仅当 load_all_comments=true 时生效
- `post_comment_to_feed` - 发表评论到小红书帖子（必需：feed_id, xsec_token, content）
- `reply_comment_in_feed` - 回复笔记下的指定评论（必需：feed_id, xsec_token, content，以及 comment_id 或 user_id 至少一个）
- `like_feed` - 点赞/取消点赞（必需：feed_id, xsec_token）
  - `unlike`: 是否取消点赞（可选），true 为取消点赞，默认为点赞
-',
  941,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'af74fb32-9d35-4746-8c89-a655df218aca',
  'github.com/triggerdotdev/trigger.dev',
  'trigger.dev',
  'Trigger.dev – build and deploy durable AI agents and workflows',
  'https://github.com/triggerdotdev/trigger.dev',
  'https://trigger.dev/changelog',
  'npm',
  'trigger.dev',
  'npx -y trigger.dev',
  '{
  "mcpServers": {
    "trigger-dev": {
      "command": "npx",
      "args": [
        "-y",
        "trigger.dev"
      ]
    }
  }
}',
  'stdio',
  NULL,
  16738,
  1524,
  262,
  '2026-11-03T11:54:09Z',
  85,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a7902cf3-7609-4ce7-bb49-c1613f58272f',
  (SELECT id FROM servers WHERE canonical_key = 'github.com/triggerdotdev/trigger.dev'),
  'Human-in-the-loop',
  'Programmatically pause your tasks until a human can approve, reject or give feedback.',
  85,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '8c4a000e-bcda-43d4-86f1-f10e64f1e166',
  'pkg:npm/agent-device',
  'agent-device',
  'Open source device layer for AI coding agents: a CLI, MCP server, and typed Node.js API to control mobile, web, TV, and desktop apps on devices and simulators, locally or in the cloud.',
  'git+https://github.com/callstack/agent-device.git',
  'https://agent-device.dev/',
  'npm',
  'agent-device',
  'npx -y agent-device',
  '{
  "mcpServers": {
    "agent-device": {
      "command": "npx",
      "args": [
        "-y",
        "agent-device"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-02T16:30:59.659Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '277bbfb2-4deb-4f3b-8fc5-a1275c99631f',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/agent-device'),
  'agent_device_tool',
  'Open source device layer for AI coding agents: a CLI, MCP server, and typed Node.js API to control mobile, web, TV, and desktop apps on devices and simulators, locally or in the cloud.',
  113,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '6d552010-ae2c-4fe5-b697-bbe072264331',
  'pkg:npm/rea-agents',
  'rea-agents',
  'Reverse engineer anything from your terminal or agent with one CLI and MCP server.',
  'git+https://github.com/morluto/rea.git',
  'https://github.com/morluto/rea#readme',
  'npm',
  'rea-agents',
  'npx -y rea-agents',
  '{
  "mcpServers": {
    "rea-agents": {
      "command": "npx",
      "args": [
        "-y",
        "rea-agents"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-10-25T09:07:31.585Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a308b7ad-c39f-4d22-b1ba-e08c9c97f80a',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/rea-agents'),
  'rea_agents_tool',
  'Reverse engineer anything from your terminal or agent with one CLI and MCP server.',
  84,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '73cd4fef-1419-4b14-bdd1-27ec1bf7eca6',
  'pkg:npm/yahoo-finance2',
  'yahoo-finance2',
  'JS API for Yahoo Finance',
  'git+https://github.com/gadicc/yahoo-finance2.git',
  'https://github.com/gadicc/yahoo-finance2#readme',
  'npm',
  'yahoo-finance2',
  'npx -y yahoo-finance2',
  '{
  "mcpServers": {
    "yahoo-finance2": {
      "command": "npx",
      "args": [
        "-y",
        "yahoo-finance2"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-08T13:05:08.873Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '17a9bc71-2720-46e3-927e-206d44671e7b',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/yahoo-finance2'),
  'yahoo_finance2_tool',
  'JS API for Yahoo Finance',
  67,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'ecac36b6-8bc3-4417-a75c-62ceed56c0ce',
  'pkg:npm/@mcp-b/transports',
  '@mcp-b/transports',
  'Browser transport implementations for Model Context Protocol (MCP) - postMessage, Chrome extension messaging, and iframe communication for AI agents and LLMs',
  'git+https://github.com/WebMCP-org/npm-packages.git',
  'https://docs.mcp-b.ai/packages/transports/reference',
  'npm',
  '@mcp-b/transports',
  'npx -y @mcp-b/transports',
  '{
  "mcpServers": {
    "-mcp-b-transports": {
      "command": "npx",
      "args": [
        "-y",
        "@mcp-b/transports"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-10T04:29:54.378Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8a259217-633e-4c06-ba68-841c87192591',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@mcp-b/transports'),
  '_mcp_b_transports_tool',
  'Browser transport implementations for Model Context Protocol (MCP) - postMessage, Chrome extension messaging, and iframe communication for AI agents and LLMs',
  105,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '2a4540f2-8303-4924-9a2e-1fa7fa125ed9',
  'pkg:npm/@zereight/mcp-gitlab',
  '@zereight/mcp-gitlab',
  'GitLab MCP server for projects, merge requests, issues, pipelines, wiki, releases, and more',
  'git+https://github.com/zereight/gitlab-mcp.git',
  'https://zereight.github.io/gitlab-mcp/',
  'npm',
  '@zereight/mcp-gitlab',
  'npx -y @zereight/mcp-gitlab',
  '{
  "mcpServers": {
    "-zereight-mcp-gitlab": {
      "command": "npx",
      "args": [
        "-y",
        "@zereight/mcp-gitlab"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-05T13:31:25.237Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'aa6ec854-7895-4db9-a964-6dbb50bf5141',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@zereight/mcp-gitlab'),
  '_zereight_mcp_gitlab_tool',
  'GitLab MCP server for projects, merge requests, issues, pipelines, wiki, releases, and more',
  86,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'fbdd910b-16ff-49e0-8fbc-2113d1973eb9',
  'pkg:npm/@mcp-b/webmcp-ts-sdk',
  '@mcp-b/webmcp-ts-sdk',
  'WebMCP browser adapter extending the upstream API with MCP capabilities',
  'git+https://github.com/WebMCP-org/npm-packages.git',
  'https://docs.mcp-b.ai/packages/webmcp-ts-sdk/reference',
  'npm',
  '@mcp-b/webmcp-ts-sdk',
  'npx -y @mcp-b/webmcp-ts-sdk',
  '{
  "mcpServers": {
    "-mcp-b-webmcp-ts-sdk": {
      "command": "npx",
      "args": [
        "-y",
        "@mcp-b/webmcp-ts-sdk"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-10T04:30:09.729Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'aeb909eb-3fe5-4ac8-beac-514860c4ddd7',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@mcp-b/webmcp-ts-sdk'),
  '_mcp_b_webmcp_ts_sdk_tool',
  'WebMCP browser adapter extending the upstream API with MCP capabilities',
  81,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '98d2cc92-eae4-4fb6-8e75-6164da49490c',
  'pkg:npm/kordoc',
  'kordoc',
  'Parse Korean documents (HWP3-5, HWPX, HWPML, PDF, XLS(X), DOCX) to Markdown — CLI + MCP server with lossless patch/roundtrip, form-filler, document diff, print & layout-preserving SVG renderer',
  'git+https://github.com/chrisryugj/kordoc.git',
  'https://github.com/chrisryugj/kordoc#readme',
  'npm',
  'kordoc',
  'npx -y kordoc',
  '{
  "mcpServers": {
    "kordoc": {
      "command": "npx",
      "args": [
        "-y",
        "kordoc"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-10T11:07:44.352Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd947b88a-0c39-4cad-a60f-b8228fcd879c',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/kordoc'),
  'kordoc_tool',
  'Parse Korean documents (HWP3-5, HWPX, HWPML, PDF, XLS(X), DOCX) to Markdown — CLI + MCP server with lossless patch/roundtrip, form-filler, document diff, print & layout-preserving SVG renderer',
  115,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'ac671bd3-981a-4715-8036-5a537db989ac',
  'pkg:npm/@currents/mcp',
  '@currents/mcp',
  'Currents MCP server',
  'git+https://github.com/currents-dev/currents-mcp.git',
  'https://currents.dev',
  'npm',
  '@currents/mcp',
  'npx -y @currents/mcp',
  '{
  "mcpServers": {
    "-currents-mcp": {
      "command": "npx",
      "args": [
        "-y",
        "@currents/mcp"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-10-14T18:31:14.957Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '711fd0c5-2cd0-4832-82ba-fab0509c7f77',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@currents/mcp'),
  '_currents_mcp_tool',
  'Currents MCP server',
  66,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '04e8481c-6804-4797-8e2c-87627e98fa34',
  'pkg:npm/@yawlabs/ctxlint',
  '@yawlabs/ctxlint',
  'Linter for AI agent context files and MCP configs: CLAUDE.md, AGENTS.md, .cursorrules, .mcp.json - catches broken paths, wrong commands, leaked secrets',
  'git+https://github.com/YawLabs/ctxlint.git',
  'https://yaw.sh/mcp-servers/ctxlint/',
  'npm',
  '@yawlabs/ctxlint',
  'npx -y @yawlabs/ctxlint',
  '{
  "mcpServers": {
    "-yawlabs-ctxlint": {
      "command": "npx",
      "args": [
        "-y",
        "@yawlabs/ctxlint"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-10-31T02:49:29.057Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8738582b-9262-42c5-9e97-bec83d6d5503',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@yawlabs/ctxlint'),
  '_yawlabs_ctxlint_tool',
  'Linter for AI agent context files and MCP configs: CLAUDE.md, AGENTS.md, .cursorrules, .mcp.json - catches broken paths, wrong commands, leaked secrets',
  104,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '1c29e018-291f-42cc-af86-9419a416366b',
  'pkg:npm/@nanonets/graft',
  '@nanonets/graft',
  'Build a repo''s context graph as a folder of linked markdown files: a local, regenerable cache that every query keeps in sync with your code.',
  'git+https://github.com/trailhq/Trail-Code.git',
  'https://github.com/trailhq/Trail-Code#readme',
  'npm',
  '@nanonets/graft',
  'npx -y @nanonets/graft',
  '{
  "mcpServers": {
    "-nanonets-graft": {
      "command": "npx",
      "args": [
        "-y",
        "@nanonets/graft"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-06T11:54:11.476Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'e8d7c028-f1c8-4dc4-a076-cfb495e68f73',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@nanonets/graft'),
  '_nanonets_graft_tool',
  'Build a repo''s context graph as a folder of linked markdown files: a local, regenerable cache that every query keeps in sync with your code.',
  100,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'b6ae2ef8-edd3-4101-9fdc-b2ca0459dade',
  'pkg:npm/@serdnaley/metabase-mcp',
  '@serdnaley/metabase-mcp',
  'Headless MCP server for Metabase: API-key auth (no OAuth), stdio or HTTP, 178 tools with toolsets, works on every Metabase tier',
  'git+https://github.com/Serdnaley/metabase-mcp.git',
  'https://serdnaley.github.io/metabase-mcp/',
  'npm',
  '@serdnaley/metabase-mcp',
  'npx -y @serdnaley/metabase-mcp',
  '{
  "mcpServers": {
    "-serdnaley-metabase-mcp": {
      "command": "npx",
      "args": [
        "-y",
        "@serdnaley/metabase-mcp"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-03T09:56:06.977Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b89c5638-c59a-41cb-9d85-31834c4c4f0d',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@serdnaley/metabase-mcp'),
  '_serdnaley_metabase_mcp_tool',
  'Headless MCP server for Metabase: API-key auth (no OAuth), stdio or HTTP, 178 tools with toolsets, works on every Metabase tier',
  97,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'c6b9c5d2-9f0c-4567-b03f-366f68576978',
  'pkg:npm/@imgly/codesign-mcp',
  '@imgly/codesign-mcp',
  'A real design engine for your AI agent: generate designs, print-ready PDFs and videos with audio, over MCP.',
  'git+https://github.com/imgly/imgly-codesign.git',
  'https://codesign.co',
  'npm',
  '@imgly/codesign-mcp',
  'npx -y @imgly/codesign-mcp',
  '{
  "mcpServers": {
    "-imgly-codesign-mcp": {
      "command": "npx",
      "args": [
        "-y",
        "@imgly/codesign-mcp"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-04T15:46:37.487Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '61c35c17-d30d-4c58-95ee-faeb6b6e8033',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@imgly/codesign-mcp'),
  '_imgly_codesign_mcp_tool',
  'A real design engine for your AI agent: generate designs, print-ready PDFs and videos with audio, over MCP.',
  91,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'fdf402bd-39f0-417c-bf9e-3c743c7dd48e',
  'pkg:npm/@next-ai-drawio/mcp-server',
  '@next-ai-drawio/mcp-server',
  'draw.io MCP server for Claude Code, Cursor, Codex and VS Code: the AI draws on a live browser canvas you can also edit by hand, with versions and undo',
  'git+https://github.com/DayuanJiang/next-ai-draw-io.git',
  'https://github.com/DayuanJiang/next-ai-draw-io/tree/main/packages/mcp-server#readme',
  'npm',
  '@next-ai-drawio/mcp-server',
  'npx -y @next-ai-drawio/mcp-server',
  '{
  "mcpServers": {
    "-next-ai-drawio-mcp-server": {
      "command": "npx",
      "args": [
        "-y",
        "@next-ai-drawio/mcp-server"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-07T07:17:49.056Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a40abe2d-9a4e-47f1-a2e7-7aebe4fd66b7',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@next-ai-drawio/mcp-server'),
  '_next_ai_drawio_mcp_server_tool',
  'draw.io MCP server for Claude Code, Cursor, Codex and VS Code: the AI draws on a live browser canvas you can also edit by hand, with versions and undo',
  103,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'd19fac6c-c577-4500-b16f-814d89e9f779',
  'pkg:npm/@cargo-ai/cli',
  '@cargo-ai/cli',
  'Cargo, the go-to-market platform, from your terminal or coding agent: find and verify work emails, enrich companies and contacts, score leads and sync them to your CRM (HubSpot, Salesforce) across 130+ integrations, run plays and workflows, and serve it a',
  'git+https://github.com/getcargohq/cargo.git',
  'https://getcargo.ai',
  'npm',
  '@cargo-ai/cli',
  'npx -y @cargo-ai/cli',
  '{
  "mcpServers": {
    "-cargo-ai-cli": {
      "command": "npx",
      "args": [
        "-y",
        "@cargo-ai/cli"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-09T23:59:11.681Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '60a83838-209d-4f7d-8884-6d90ed682326',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@cargo-ai/cli'),
  '_cargo_ai_cli_tool',
  'Cargo, the go-to-market platform, from your terminal or coding agent: find and verify work emails, enrich companies and contacts, score leads and sync them to your CRM (HubSpot, Salesforce) across 130+ integrations, run plays and workflows, and serve it a',
  133,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '115b8e9d-a782-4985-87cd-bff46a5cf5fd',
  'pkg:npm/@mcp-b/react-webmcp',
  '@mcp-b/react-webmcp',
  'React hooks for Model Context Protocol (MCP) - expose React components as AI tools for Claude, ChatGPT, Cursor, and Copilot',
  'git+https://github.com/WebMCP-org/npm-packages.git',
  'https://docs.mcp-b.ai/packages/react-webmcp/reference',
  'npm',
  '@mcp-b/react-webmcp',
  'npx -y @mcp-b/react-webmcp',
  '{
  "mcpServers": {
    "-mcp-b-react-webmcp": {
      "command": "npx",
      "args": [
        "-y",
        "@mcp-b/react-webmcp"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-10T04:31:15.858Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'f0aad893-f63c-4e94-ab6a-6a39bd7fbda7',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@mcp-b/react-webmcp'),
  '_mcp_b_react_webmcp_tool',
  'React hooks for Model Context Protocol (MCP) - expose React components as AI tools for Claude, ChatGPT, Cursor, and Copilot',
  96,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '9055ce33-5dd4-485c-86dc-0ca588a2552a',
  'pkg:npm/@bitbonsai/mcpvault',
  '@bitbonsai/mcpvault',
  'Universal AI bridge for Obsidian vaults - connect any MCP-compatible assistant',
  'git+https://github.com/bitbonsai/mcpvault.git',
  'https://mcpvault.org',
  'npm',
  '@bitbonsai/mcpvault',
  'npx -y @bitbonsai/mcpvault',
  '{
  "mcpServers": {
    "-bitbonsai-mcpvault": {
      "command": "npx",
      "args": [
        "-y",
        "@bitbonsai/mcpvault"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-10-31T23:34:45.348Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '85ff30b6-3bf2-4da8-ab94-1f2f45531899',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@bitbonsai/mcpvault'),
  '_bitbonsai_mcpvault_tool',
  'Universal AI bridge for Obsidian vaults - connect any MCP-compatible assistant',
  83,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '8609e86a-6239-4f4e-9d3f-8a5a8f91f923',
  'pkg:npm/@postman/postman-mcp-server',
  '@postman/postman-mcp-server',
  'Postman MCP Server — connect AI agents (Claude Code, Cursor, VS Code Copilot, Gemini CLI) to your Postman collections, specifications, and environments via Model Context Protocol (MCP)',
  'git+https://github.com/postmanlabs/postman-mcp-server.git',
  'https://www.postman.com/product/mcp-server/',
  'npm',
  '@postman/postman-mcp-server',
  'npx -y @postman/postman-mcp-server',
  '{
  "mcpServers": {
    "-postman-postman-mcp-server": {
      "command": "npx",
      "args": [
        "-y",
        "@postman/postman-mcp-server"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-10-29T17:27:16.109Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '9251e197-15a4-4a89-adbc-f5acc78ee3ef',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@postman/postman-mcp-server'),
  '_postman_postman_mcp_server_tool',
  'Postman MCP Server — connect AI agents (Claude Code, Cursor, VS Code Copilot, Gemini CLI) to your Postman collections, specifications, and environments via Model Context Protocol (MCP)',
  113,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '7cc209bd-8f68-44ec-94c2-5c87f7b89cde',
  'pkg:npm/@microsoft/workiq',
  '@microsoft/workiq',
  'MCP server for Microsoft 365 Copilot',
  'git+https://github.com/microsoft/work-iq.git',
  'https://github.com/microsoft/work-iq#readme',
  'npm',
  '@microsoft/workiq',
  'npx -y @microsoft/workiq',
  '{
  "mcpServers": {
    "-microsoft-workiq": {
      "command": "npx",
      "args": [
        "-y",
        "@microsoft/workiq"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-09-24T22:12:48.551Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '05b5ad77-2c8d-4575-afc6-21bed76bb6df',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@microsoft/workiq'),
  '_microsoft_workiq_tool',
  'MCP server for Microsoft 365 Copilot',
  71,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'b0d33e48-3422-4929-925b-803e447612e9',
  'pkg:npm/@frontmcp/sdk',
  '@frontmcp/sdk',
  'TypeScript framework for building MCP servers: tools, resources and prompts as decorated classes, with transports, sessions, auth and dependency injection',
  'git+https://github.com/agentfront/frontmcp.git',
  'https://frontmcp.dev',
  'npm',
  '@frontmcp/sdk',
  'npx -y @frontmcp/sdk',
  '{
  "mcpServers": {
    "-frontmcp-sdk": {
      "command": "npx",
      "args": [
        "-y",
        "@frontmcp/sdk"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-09T19:59:58.917Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '97b6dcc1-6620-436d-9ef6-be321826ca5f',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@frontmcp/sdk'),
  '_frontmcp_sdk_tool',
  'TypeScript framework for building MCP servers: tools, resources and prompts as decorated classes, with transports, sessions, auth and dependency injection',
  104,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '1ebb3f2b-d521-4edb-9d1d-1b2a20178192',
  'pkg:npm/comfyui-mcp',
  'comfyui-mcp',
  'Local-first, agent-native control plane for ComfyUI — MCP server + autonomous sidebar agent that drives your live graph in natural language on ANY LLM: Claude/ChatGPT/Gemini on your subscription (no API key), free local models via Ollama (fully offline), ',
  'git+https://github.com/artokun/comfyui-mcp.git',
  'https://comfyui-mcp.artokun.io/docs',
  'npm',
  'comfyui-mcp',
  'npx -y comfyui-mcp',
  '{
  "mcpServers": {
    "comfyui-mcp": {
      "command": "npx",
      "args": [
        "-y",
        "comfyui-mcp"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-10-14T15:42:14.743Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2c1ca497-7fb5-4e95-95c0-4a0e65c37ce8',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/comfyui-mcp'),
  'comfyui_mcp_tool',
  'Local-first, agent-native control plane for ComfyUI — MCP server + autonomous sidebar agent that drives your live graph in natural language on ANY LLM: Claude/ChatGPT/Gemini on your subscription (no API key), free local models via Ollama (fully offline), ',
  133,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '8ee81983-e373-408b-94d3-e58df36acd24',
  'pkg:npm/@cyanheads/mcp-ts-core',
  '@cyanheads/mcp-ts-core',
  'Agent-native TypeScript framework for building MCP servers.',
  'git+https://github.com/cyanheads/mcp-ts-core.git',
  'https://github.com/cyanheads/mcp-ts-core#readme',
  'npm',
  '@cyanheads/mcp-ts-core',
  'npx -y @cyanheads/mcp-ts-core',
  '{
  "mcpServers": {
    "-cyanheads-mcp-ts-core": {
      "command": "npx",
      "args": [
        "-y",
        "@cyanheads/mcp-ts-core"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-08T11:59:34.571Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '0ecd0e9d-3872-4f52-80bf-6f377c069600',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@cyanheads/mcp-ts-core'),
  '_cyanheads_mcp_ts_core_tool',
  'Agent-native TypeScript framework for building MCP servers.',
  77,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'eb0c2c32-d03d-4aec-820b-5d466c74c83c',
  'pkg:npm/@benborla29/mcp-server-mysql',
  '@benborla29/mcp-server-mysql',
  'MCP server for interacting with MySQL databases with write operations support',
  'git+https://github.com/benborla/mcp-server-mysql.git',
  'https://github.com/benborla/mcp-server-mysql',
  'npm',
  '@benborla29/mcp-server-mysql',
  'npx -y @benborla29/mcp-server-mysql',
  '{
  "mcpServers": {
    "-benborla29-mcp-server-mysql": {
      "command": "npx",
      "args": [
        "-y",
        "@benborla29/mcp-server-mysql"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-06-19T04:18:10.644Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'eb0fd610-99a1-416a-a8fc-d6f31c9a06dc',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@benborla29/mcp-server-mysql'),
  '_benborla29_mcp_server_mysql_tool',
  'MCP server for interacting with MySQL databases with write operations support',
  82,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '09d06cc0-5bab-4ad4-a759-4d5e17bee709',
  'pkg:npm/12306-mcp',
  '12306-mcp',
  'This is a 12306 ticket search server based on the Model Context Protocol (MCP). ',
  'https://www.npmjs.com/package/12306-mcp',
  'https://www.npmjs.com/package/12306-mcp',
  'npm',
  '12306-mcp',
  'npx -y 12306-mcp',
  '{
  "mcpServers": {
    "12306-mcp": {
      "command": "npx",
      "args": [
        "-y",
        "12306-mcp"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-07-30T14:24:37.839Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '955874d5-880f-406d-a382-7c1d68ff2004',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/12306-mcp'),
  '12306_mcp_tool',
  'This is a 12306 ticket search server based on the Model Context Protocol (MCP). ',
  83,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'f5c83e92-7a5d-433a-a062-55316a5d02cd',
  'pkg:npm/@aashari/mcp-server-atlassian-jira',
  '@aashari/mcp-server-atlassian-jira',
  'Node.js/TypeScript MCP server for Atlassian Jira. Equips AI systems (LLMs) with tools to list/get projects, search/get issues (using JQL/ID), and view dev info (commits, PRs). Connects AI capabilities directly into Jira project management and issue tracki',
  'git+https://github.com/aashari/mcp-server-atlassian-jira.git',
  'https://github.com/aashari/mcp-server-atlassian-jira#readme',
  'npm',
  '@aashari/mcp-server-atlassian-jira',
  'npx -y @aashari/mcp-server-atlassian-jira',
  '{
  "mcpServers": {
    "-aashari-mcp-server-atlassian-jira": {
      "command": "npx",
      "args": [
        "-y",
        "@aashari/mcp-server-atlassian-jira"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2025-12-03T06:43:40.876Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'b142b5a5-cded-418d-bd48-24a5e67c7810',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@aashari/mcp-server-atlassian-jira'),
  '_aashari_mcp_server_atlassian_jira_tool',
  'Node.js/TypeScript MCP server for Atlassian Jira. Equips AI systems (LLMs) with tools to list/get projects, search/get issues (using JQL/ID), and view dev info (commits, PRs). Connects AI capabilities directly into Jira project management and issue tracki',
  133,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '65e626d1-be91-4227-a594-72bab1d967e9',
  'pkg:npm/@hypequery/mcp',
  '@hypequery/mcp',
  'ClickHouse MCP server for Claude Code, Cursor, Codex and AI agents: governed datasets and metrics as tools, never raw SQL.',
  'git+https://github.com/hypequery/hypequery.git',
  'https://hypequery.com',
  'npm',
  '@hypequery/mcp',
  'npx -y @hypequery/mcp',
  '{
  "mcpServers": {
    "-hypequery-mcp": {
      "command": "npx",
      "args": [
        "-y",
        "@hypequery/mcp"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-09T21:05:53.294Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a28def9f-a77e-46f8-aa8a-6e8948918b2b',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@hypequery/mcp'),
  '_hypequery_mcp_tool',
  'ClickHouse MCP server for Claude Code, Cursor, Codex and AI agents: governed datasets and metrics as tools, never raw SQL.',
  95,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'f367c799-d52c-4464-ac1a-e2e380daa290',
  'pkg:npm/gdharness',
  'gdharness',
  'A harness for driving a Godot 4 project from an agent: editor addons, a runtime bridge into the running game, an MCP server in front of them, and a CLI that installs and diagnoses the Godot side.',
  'git+https://github.com/Aureliolo/gdharness.git',
  'https://github.com/Aureliolo/gdharness#readme',
  'npm',
  'gdharness',
  'npx -y gdharness',
  '{
  "mcpServers": {
    "gdharness": {
      "command": "npx",
      "args": [
        "-y",
        "gdharness"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-10T06:10:10.226Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '94af8bd6-d423-4d94-b33d-fac13e4d0a96',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/gdharness'),
  'gdharness_tool',
  'A harness for driving a Godot 4 project from an agent: editor addons, a runtime bridge into the running game, an MCP server in front of them, and a CLI that installs and diagnoses the Godot side.',
  116,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '475c2b94-6971-4225-89d9-65b7cea2ef72',
  'pkg:npm/aiwg',
  'aiwg',
  'Reusable project context and specialist workflows for the AI tools you already use. AIWG places agents, skills, commands, and rules in provider-readable locations, with optional utilities for artifact memory, workflow orchestration, recovery, and discover',
  'git+https://github.com/jmagly/aiwg.git',
  'https://aiwg.io',
  'npm',
  'aiwg',
  'npx -y aiwg',
  '{
  "mcpServers": {
    "aiwg": {
      "command": "npx",
      "args": [
        "-y",
        "aiwg"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-10T05:42:33.810Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '12b5163a-d026-4dbd-a736-93742e569c3b',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/aiwg'),
  'aiwg_tool',
  'Reusable project context and specialist workflows for the AI tools you already use. AIWG places agents, skills, commands, and rules in provider-readable locations, with optional utilities for artifact memory, workflow orchestration, recovery, and discover',
  133,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'f808ac50-1dfb-4abe-90e1-2def8c48ef67',
  'pkg:npm/@claude-flow/mcp',
  '@claude-flow/mcp',
  'Standalone MCP (Model Context Protocol) server - stdio/http/websocket transports, connection pooling, tool registry',
  'git+https://github.com/ruvnet/ruflo.git',
  'https://ruv.io',
  'npm',
  '@claude-flow/mcp',
  'npx -y @claude-flow/mcp',
  '{
  "mcpServers": {
    "-claude-flow-mcp": {
      "command": "npx",
      "args": [
        "-y",
        "@claude-flow/mcp"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-09T08:35:57.258Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '2981f378-8356-43cd-987a-36fa97653651',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@claude-flow/mcp'),
  '_claude_flow_mcp_tool',
  'Standalone MCP (Model Context Protocol) server - stdio/http/websocket transports, connection pooling, tool registry',
  93,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '53531bed-4345-45e9-8dd6-5cd797795fe9',
  'pkg:npm/semiotic',
  'semiotic',
  'Verified generative visualization for React and agents, with deterministic chart validation, repair, rendering evidence, and MCP.',
  'git+https://github.com/nteract/semiotic.git',
  'https://github.com/nteract/semiotic#readme',
  'npm',
  'semiotic',
  'npx -y semiotic',
  '{
  "mcpServers": {
    "semiotic": {
      "command": "npx",
      "args": [
        "-y",
        "semiotic"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-10-29T18:18:17.065Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '03d58192-6ad0-479f-acf5-6346794ca9ea',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/semiotic'),
  'semiotic_tool',
  'Verified generative visualization for React and agents, with deterministic chart validation, repair, rendering evidence, and MCP.',
  97,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '3ac7885c-f30a-443a-9895-c0dc23c301d4',
  'pkg:npm/@bilig/headless',
  '@bilig/headless',
  'Lower-level WorkPaper formula runtime for Node services with JSON persistence and verified formula readback.',
  'git+https://github.com/proompteng/bilig.git',
  'https://proompteng.github.io/bilig/try-bilig-headless-in-node.html',
  'npm',
  '@bilig/headless',
  'npx -y @bilig/headless',
  '{
  "mcpServers": {
    "-bilig-headless": {
      "command": "npx",
      "args": [
        "-y",
        "@bilig/headless"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-06-29T00:15:57.393Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '96bb9140-c6ed-4707-b2f2-2c2db2457f99',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@bilig/headless'),
  '_bilig_headless_tool',
  'Lower-level WorkPaper formula runtime for Node services with JSON persistence and verified formula readback.',
  91,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '4ece83f8-7b57-4d6c-84c9-9b63241db8b8',
  'pkg:npm/brightspace-mcp-server',
  'brightspace-mcp-server',
  'MCP server for Brightspace (D2L). Check grades, due dates, assignments, announcements, syllabus, rosters and more via Claude, ChatGPT, Cursor, Windsurf, or any MCP client.',
  'git+https://github.com/RohanMuppa/brightspace-mcp-server.git',
  'https://github.com/RohanMuppa/brightspace-mcp-server',
  'npm',
  'brightspace-mcp-server',
  'npx -y brightspace-mcp-server',
  '{
  "mcpServers": {
    "brightspace-mcp-server": {
      "command": "npx",
      "args": [
        "-y",
        "brightspace-mcp-server"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-10T04:30:01.926Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '6bb9be9d-3840-4f33-826f-0b1e6ae0711f',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/brightspace-mcp-server'),
  'brightspace_mcp_server_tool',
  'MCP server for Brightspace (D2L). Check grades, due dates, assignments, announcements, syllabus, rosters and more via Claude, ChatGPT, Cursor, Windsurf, or any MCP client.',
  109,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'cd5fd394-38eb-42b9-8d8b-77cbae53e0f7',
  'pkg:npm/@trailhq/trail-code',
  '@trailhq/trail-code',
  'Your team''s shared memory for coding agents: a code map on your machine, and the learnings, decisions and skills your whole team shares. Formerly graft.',
  'git+https://github.com/trailhq/Trail-Code.git',
  'https://github.com/trailhq/Trail-Code#readme',
  'npm',
  '@trailhq/trail-code',
  'npx -y @trailhq/trail-code',
  '{
  "mcpServers": {
    "-trailhq-trail-code": {
      "command": "npx",
      "args": [
        "-y",
        "@trailhq/trail-code"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-06T11:55:37.383Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '77e8c2b6-6f01-49b5-a8f6-7d4e13227ab1',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@trailhq/trail-code'),
  '_trailhq_trail_code_tool',
  'Your team''s shared memory for coding agents: a code map on your machine, and the learnings, decisions and skills your whole team shares. Formerly graft.',
  104,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'ab42d239-ed0f-4694-a9ff-a932a92c4803',
  'pkg:npm/@ironbee-ai/cli',
  '@ironbee-ai/cli',
  'The CLI for IronBee — Verification and Intelligence Layer for Agentic Development',
  'git+https://github.com/ironbee-ai/ironbee-cli.git',
  'https://github.com/ironbee-ai/ironbee-cli#readme',
  'npm',
  '@ironbee-ai/cli',
  'npx -y @ironbee-ai/cli',
  '{
  "mcpServers": {
    "-ironbee-ai-cli": {
      "command": "npx",
      "args": [
        "-y",
        "@ironbee-ai/cli"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-09T11:23:23.683Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '05f7d495-0efd-4c2e-9cfa-3b5a7f252997',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@ironbee-ai/cli'),
  '_ironbee_ai_cli_tool',
  'The CLI for IronBee — Verification and Intelligence Layer for Agentic Development',
  84,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '6f04f315-cf76-4e3f-8ca5-1f9aeb2ebcad',
  'pkg:npm/@ironbee-ai/devtools',
  '@ironbee-ai/devtools',
  'MCP Server and CLI for IronBee DevTools',
  'git+https://github.com/ironbee-ai/ironbee-devtools.git',
  'https://github.com/ironbee-ai/ironbee-devtools',
  'npm',
  '@ironbee-ai/devtools',
  'npx -y @ironbee-ai/devtools',
  '{
  "mcpServers": {
    "-ironbee-ai-devtools": {
      "command": "npx",
      "args": [
        "-y",
        "@ironbee-ai/devtools"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-06T23:56:07.126Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'aa62484e-485d-4649-8a7d-2e06e3844559',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@ironbee-ai/devtools'),
  '_ironbee_ai_devtools_tool',
  'MCP Server and CLI for IronBee DevTools',
  72,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'b06c93bf-7264-4b60-8bbd-6db90e8869f7',
  'pkg:npm/dsh-mcp-connector',
  'dsh-mcp-connector',
  'MCP Connector for DeepSeek Harness: a data marketplace connecting enterprise, financial, legal, patent and research data. Manage authorization, search tools and troubleshoot MCP connections. Supports OAuth, API keys and HTTP/stdio.',
  'git+https://github.com/duhu2000/dsh-mcp-connector.git',
  'https://github.com/duhu2000/dsh-mcp-connector#readme',
  'npm',
  'dsh-mcp-connector',
  'npx -y dsh-mcp-connector',
  '{
  "mcpServers": {
    "dsh-mcp-connector": {
      "command": "npx",
      "args": [
        "-y",
        "dsh-mcp-connector"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-10T12:10:28.687Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'c127fc62-d79b-4369-b10a-d584f3d90c4b',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/dsh-mcp-connector'),
  'dsh_mcp_connector_tool',
  'MCP Connector for DeepSeek Harness: a data marketplace connecting enterprise, financial, legal, patent and research data. Manage authorization, search tools and troubleshoot MCP connections. Supports OAuth, API keys and HTTP/stdio.',
  126,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'dfaaab14-9ab4-4dab-b7cf-bf1e994059e7',
  'pkg:npm/@aashari/mcp-server-atlassian-bitbucket',
  '@aashari/mcp-server-atlassian-bitbucket',
  'Node.js/TypeScript MCP server for Atlassian Bitbucket. Enables AI systems (LLMs) to interact with workspaces, repositories, and pull requests via tools (list, get, comment, search). Connects AI directly to version control workflows through the standard MC',
  'git+https://github.com/aashari/mcp-server-atlassian-bitbucket.git',
  'https://github.com/aashari/mcp-server-atlassian-bitbucket#readme',
  'npm',
  '@aashari/mcp-server-atlassian-bitbucket',
  'npx -y @aashari/mcp-server-atlassian-bitbucket',
  '{
  "mcpServers": {
    "-aashari-mcp-server-atlassian-bitbucket": {
      "command": "npx",
      "args": [
        "-y",
        "@aashari/mcp-server-atlassian-bitbucket"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-02-17T08:38:50.868Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '1414f041-cc43-4f74-88e7-97b97dc90043',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@aashari/mcp-server-atlassian-bitbucket'),
  '_aashari_mcp_server_atlassian_bitbucket_tool',
  'Node.js/TypeScript MCP server for Atlassian Bitbucket. Enables AI systems (LLMs) to interact with workspaces, repositories, and pull requests via tools (list, get, comment, search). Connects AI directly to version control workflows through the standard MC',
  133,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '88c25e35-1b07-4153-8204-3ff82750b0cd',
  'pkg:npm/leadsradar-agent',
  'leadsradar-agent',
  '探栗（LeadsRadar）AI 助手接入包——让豆包工作 / WorkBuddy / Codex / Claude 直接管住你的小红书·抖音获客雷达，全程本机流转',
  'https://www.npmjs.com/package/leadsradar-agent',
  'https://www.npmjs.com/package/leadsradar-agent',
  'npm',
  'leadsradar-agent',
  'npx -y leadsradar-agent',
  '{
  "mcpServers": {
    "leadsradar-agent": {
      "command": "npx",
      "args": [
        "-y",
        "leadsradar-agent"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-04T01:08:02.001Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '053dccc1-bcf1-4557-8444-49e9f7beaddf',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/leadsradar-agent'),
  'leadsradar_agent_tool',
  '探栗（LeadsRadar）AI 助手接入包——让豆包工作 / WorkBuddy / Codex / Claude 直接管住你的小红书·抖音获客雷达，全程本机流转',
  84,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '285a77ad-88a8-444c-87c4-286c8b85c394',
  'pkg:npm/ffmpeg-skill',
  'ffmpeg-skill',
  'Agent Skill that gives coding agents (Claude Code, Cursor, Codex) a local video editor: 42 FFmpeg tools with a machine-readable contract, contract-derived MCP server, FFmpeg capability detection, probe-first / verify-last workflow. Cut, join, silence remo',
  'git+https://github.com/kajisho5/ffmpeg-skill.git',
  'https://github.com/kajisho5/ffmpeg-skill#readme',
  'npm',
  'ffmpeg-skill',
  'npx -y ffmpeg-skill',
  '{
  "mcpServers": {
    "ffmpeg-skill": {
      "command": "npx",
      "args": [
        "-y",
        "ffmpeg-skill"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-07T13:25:59.103Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '1dbb995c-a74c-4d2f-8086-f850051dc10a',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/ffmpeg-skill'),
  'ffmpeg_skill_tool',
  'Agent Skill that gives coding agents (Claude Code, Cursor, Codex) a local video editor: 42 FFmpeg tools with a machine-readable contract, contract-derived MCP server, FFmpeg capability detection, probe-first / verify-last workflow. Cut, join, silence remo',
  133,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'f183263b-4e07-45de-aef7-3033e09962d0',
  'pkg:npm/@procedures/mcp-server',
  '@procedures/mcp-server',
  'Model Context Protocol server transport: serve typed procedures as MCP tools to Claude and other MCP clients, with streaming progress, list_changed and an expose policy.',
  'git+https://github.com/mark1russell7/client.git',
  'https://mark1russell7.github.io/client/',
  'npm',
  '@procedures/mcp-server',
  'npx -y @procedures/mcp-server',
  '{
  "mcpServers": {
    "-procedures-mcp-server": {
      "command": "npx",
      "args": [
        "-y",
        "@procedures/mcp-server"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-09T19:50:25.119Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '946bd540-5499-4a85-909a-e8cf60eb3be1',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@procedures/mcp-server'),
  '_procedures_mcp_server_tool',
  'Model Context Protocol server transport: serve typed procedures as MCP tools to Claude and other MCP clients, with streaming progress, list_changed and an expose policy.',
  109,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'b3349d75-7962-456b-b7ff-7f3bcd74b92f',
  'pkg:npm/hermoso',
  'hermoso',
  'AI marketing agent and AI ad generator, run from your own AI agent. 1182 tools. No markup on models on Starter and up. Publishing, scheduling, ad campaign management, comments, DMs and analytics cost no credits on any plan; Free includes 10 posts a month ',
  'git+https://github.com/hermoso-ai/hermoso.git',
  'https://hermoso.ai',
  'npm',
  'hermoso',
  'npx -y hermoso',
  '{
  "mcpServers": {
    "hermoso": {
      "command": "npx",
      "args": [
        "-y",
        "hermoso"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-07T20:05:42.707Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'eede1c5a-d1b7-45d4-af19-54f92174f680',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/hermoso'),
  'hermoso_tool',
  'AI marketing agent and AI ad generator, run from your own AI agent. 1182 tools. No markup on models on Starter and up. Publishing, scheduling, ad campaign management, comments, DMs and analytics cost no credits on any plan; Free includes 10 posts a month ',
  133,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '0828e57b-c194-4214-ae9b-bb539710bff6',
  'pkg:npm/obsidian-mcp-server',
  'obsidian-mcp-server',
  'Read, write, search, and surgically edit Obsidian vault notes, tags, and frontmatter via MCP. STDIO or Streamable HTTP.',
  'git+https://github.com/cyanheads/obsidian-mcp-server.git',
  'https://github.com/cyanheads/obsidian-mcp-server#readme',
  'npm',
  'obsidian-mcp-server',
  'npx -y obsidian-mcp-server',
  '{
  "mcpServers": {
    "obsidian-mcp-server": {
      "command": "npx",
      "args": [
        "-y",
        "obsidian-mcp-server"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-10-31T04:19:37.010Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '6ef35fc6-6442-4c9b-88f9-255a9aeaadc7',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/obsidian-mcp-server'),
  'obsidian_mcp_server_tool',
  'Read, write, search, and surgically edit Obsidian vault notes, tags, and frontmatter via MCP. STDIO or Streamable HTTP.',
  94,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'd51c621e-33e9-4a59-863e-7b8aad9cad4c',
  'pkg:npm/@aashari/mcp-server-atlassian-confluence',
  '@aashari/mcp-server-atlassian-confluence',
  'Node.js/TypeScript MCP server for Atlassian Confluence. Provides tools enabling AI systems (LLMs) to list/get spaces & pages (content formatted as Markdown) and search via CQL. Connects AI seamlessly to Confluence knowledge bases using the standard MCP in',
  'git+https://github.com/aashari/mcp-server-atlassian-confluence.git',
  'https://github.com/aashari/mcp-server-atlassian-confluence#readme',
  'npm',
  '@aashari/mcp-server-atlassian-confluence',
  'npx -y @aashari/mcp-server-atlassian-confluence',
  '{
  "mcpServers": {
    "-aashari-mcp-server-atlassian-confluence": {
      "command": "npx",
      "args": [
        "-y",
        "@aashari/mcp-server-atlassian-confluence"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2025-12-03T06:43:41.304Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'c739a7ae-d981-4f48-af70-1d3203490026',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@aashari/mcp-server-atlassian-confluence'),
  '_aashari_mcp_server_atlassian_confluence_tool',
  'Node.js/TypeScript MCP server for Atlassian Confluence. Provides tools enabling AI systems (LLMs) to list/get spaces & pages (content formatted as Markdown) and search via CQL. Connects AI seamlessly to Confluence knowledge bases using the standard MCP in',
  133,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '8c807f90-42d8-4498-89cd-bd6df01120c5',
  'pkg:npm/npm-deprecated-check',
  'npm-deprecated-check',
  'Check for deprecated packages',
  'git+https://github.com/KID-joker/npm-deprecated-check.git',
  'https://github.com/KID-joker/npm-deprecated-check#readme',
  'npm',
  'npm-deprecated-check',
  'npx -y npm-deprecated-check',
  '{
  "mcpServers": {
    "npm-deprecated-check": {
      "command": "npx",
      "args": [
        "-y",
        "npm-deprecated-check"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-05-27T01:20:11.500Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '3da170fc-0841-4dde-950e-9f1b760b8654',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/npm-deprecated-check'),
  'npm_deprecated_check_tool',
  'Check for deprecated packages',
  69,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'dcd979ef-4fac-4209-81c9-342955823c3f',
  'pkg:npm/premiere-pro-mcp',
  'premiere-pro-mcp',
  'MCP server for Adobe Premiere Pro with 447 core AI video editing tools, a guarded After Effects MOGRT studio, and a capability-aware UXP bridge for supported Premiere workflows.',
  'git+https://github.com/leancoderkavy/premiere-pro-mcp.git',
  'https://premiere-pro-mcp.com/',
  'npm',
  'premiere-pro-mcp',
  'npx -y premiere-pro-mcp',
  '{
  "mcpServers": {
    "premiere-pro-mcp": {
      "command": "npx",
      "args": [
        "-y",
        "premiere-pro-mcp"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-08T05:31:25.247Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'a5e4d0a4-137c-4482-bbbe-821ab7bba7fe',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/premiere-pro-mcp'),
  'premiere_pro_mcp_tool',
  'MCP server for Adobe Premiere Pro with 447 core AI video editing tools, a guarded After Effects MOGRT studio, and a capability-aware UXP bridge for supported Premiere workflows.',
  111,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '448eaf32-cfe4-4b7b-acce-4234e0a04769',
  'pkg:npm/aiterm-mcp',
  'aiterm-mcp',
  'Persistent terminal MCP with one harness-based launcher for Claude Code, Codex CLI, Grok CLI, Cursor Agent CLI, and Antigravity CLI, plus durable PTYs for SSH, containers, and REPLs.',
  'git+https://github.com/kitepon/aiterm-mcp.git',
  'https://github.com/kitepon/aiterm-mcp#readme',
  'npm',
  'aiterm-mcp',
  'npx -y aiterm-mcp',
  '{
  "mcpServers": {
    "aiterm-mcp": {
      "command": "npx",
      "args": [
        "-y",
        "aiterm-mcp"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-10T12:10:54.645Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  'd35a1bff-295d-4ec6-b8a6-2eee3906fa00',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/aiterm-mcp'),
  'aiterm_mcp_tool',
  'Persistent terminal MCP with one harness-based launcher for Claude Code, Codex CLI, Grok CLI, Cursor Agent CLI, and Antigravity CLI, plus durable PTYs for SSH, containers, and REPLs.',
  112,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  '186fec85-7836-492c-b737-865ee75d3db4',
  'pkg:npm/@cyanheads/pubmed-mcp-server',
  '@cyanheads/pubmed-mcp-server',
  'Search PubMed/Europe PMC, fetch articles and full text (PMC/EPMC/Unpaywall), citations, MeSH terms via MCP. STDIO or Streamable HTTP.',
  'git+https://github.com/cyanheads/pubmed-mcp-server.git',
  'https://github.com/cyanheads/pubmed-mcp-server#readme',
  'npm',
  '@cyanheads/pubmed-mcp-server',
  'npx -y @cyanheads/pubmed-mcp-server',
  '{
  "mcpServers": {
    "-cyanheads-pubmed-mcp-server": {
      "command": "npx",
      "args": [
        "-y",
        "@cyanheads/pubmed-mcp-server"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-03T08:04:00.029Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '8dcfebaf-0621-41b8-86b3-128878ac789c',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@cyanheads/pubmed-mcp-server'),
  '_cyanheads_pubmed_mcp_server_tool',
  'Search PubMed/Europe PMC, fetch articles and full text (PMC/EPMC/Unpaywall), citations, MeSH terms via MCP. STDIO or Streamable HTTP.',
  98,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'edf50d61-2934-4079-b6ca-e72d40e82d66',
  'pkg:npm/@structured-world/gitlab-mcp',
  '@structured-world/gitlab-mcp',
  'Advanced GitLab MCP server',
  'git+https://github.com/structured-world/gitlab-mcp.git',
  'https://github.com/structured-world/gitlab-mcp#readme',
  'npm',
  '@structured-world/gitlab-mcp',
  'npx -y @structured-world/gitlab-mcp',
  '{
  "mcpServers": {
    "-structured-world-gitlab-mcp": {
      "command": "npx",
      "args": [
        "-y",
        "@structured-world/gitlab-mcp"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-09T20:35:01.328Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '00ee88cd-c969-4722-bab0-70d6dc48afef',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@structured-world/gitlab-mcp'),
  '_structured_world_gitlab_mcp_tool',
  'Advanced GitLab MCP server',
  68,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'dbcc5837-c100-4a8f-8a23-bb830c223d70',
  'pkg:npm/agentic-payments',
  'agentic-payments',
  'Payment authorization for AI agents: Ed25519 spending mandates, multi-agent consensus, RFC 9421 signed payment requests, and an MCP server.',
  'git+https://github.com/agentic-catalog/agentic-payments.git',
  'https://ruv.io',
  'npm',
  'agentic-payments',
  'npx -y agentic-payments',
  '{
  "mcpServers": {
    "agentic-payments": {
      "command": "npx",
      "args": [
        "-y",
        "agentic-payments"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-09T02:54:10.526Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '37fbae85-0243-47e8-aaa1-ee95fd001d42',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/agentic-payments'),
  'agentic_payments_tool',
  'Payment authorization for AI agents: Ed25519 spending mandates, multi-agent consensus, RFC 9421 signed payment requests, and an MCP server.',
  100,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'e31ffe4f-8004-471f-93f6-a508e13bcc78',
  'pkg:npm/korean-law-mcp',
  'korean-law-mcp',
  '법제처 42개 API → 9개 MCP 도구. 법령·판례·조례·조약 + 다단계 리서치(legal_research, 8 task) + 정밀분석(legal_analysis: 인용검증·판례생사·행위시법·영향그래프) + 시점 비교(time_travel) + 상황별 5단계 안내(action_plan) + 국세청 해석례(nts)',
  'git+https://github.com/chrisryugj/korean-law-mcp.git',
  'https://github.com/chrisryugj/korean-law-mcp#readme',
  'npm',
  'korean-law-mcp',
  'npx -y korean-law-mcp',
  '{
  "mcpServers": {
    "korean-law-mcp": {
      "command": "npx",
      "args": [
        "-y",
        "korean-law-mcp"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-11-03T12:15:48.853Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '15053f80-76c8-451a-bc36-ca2a7c362a6b',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/korean-law-mcp'),
  'korean_law_mcp_tool',
  '법제처 42개 API → 9개 MCP 도구. 법령·판례·조례·조약 + 다단계 리서치(legal_research, 8 task) + 정밀분석(legal_analysis: 인용검증·판례생사·행위시법·영향그래프) + 시점 비교(time_travel) + 상황별 5단계 안내(action_plan) + 국세청 해석례(nts)',
  111,
  'readme'
);

INSERT INTO servers (
  id, canonical_key, name, description, repo_url, homepage_url,
  package_registry, package_name, install_command, client_config,
  transport, remote_url, stars, forks, open_issues, last_pushed_at,
  token_cost_estimate, status, official, updated_at
) VALUES (
  'f50b4d1c-d830-4801-bc79-4868be8c4abc',
  'pkg:npm/@rigour-labs/mcp',
  '@rigour-labs/mcp',
  'Rigour''s MCP server: lets coding agents review their change, check for an existing helper before writing a new one, and recall the team''s lessons. Works with Claude Code, Cursor and other MCP clients.',
  'git+https://github.com/rigour-labs/rigour.git',
  'https://rigour.run',
  'npm',
  '@rigour-labs/mcp',
  'npx -y @rigour-labs/mcp',
  '{
  "mcpServers": {
    "-rigour-labs-mcp": {
      "command": "npx",
      "args": [
        "-y",
        "@rigour-labs/mcp"
      ]
    }
  }
}',
  'stdio',
  NULL,
  1000,
  0,
  0,
  '2026-10-19T11:25:04.757Z',
  180,
  'active',
  0,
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

INSERT INTO tools (
  id, server_id, name, description, token_cost, extraction_method
) VALUES (
  '86ed939d-5497-466b-aad3-34dbf44ba7d0',
  (SELECT id FROM servers WHERE canonical_key = 'pkg:npm/@rigour-labs/mcp'),
  '_rigour_labs_mcp_tool',
  'Rigour''s MCP server: lets coding agents review their change, check for an existing helper before writing a new one, and recall the team''s lessons. Works with Claude Code, Cursor and other MCP clients.',
  118,
  'readme'
);