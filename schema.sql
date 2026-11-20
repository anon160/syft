-- Cloudflare D1 Database Schema for MCP Search Engine

PRAGMA foreign_keys = ON;

-- 1. Main Servers Table
CREATE TABLE IF NOT EXISTS servers (
  id TEXT PRIMARY KEY,
  canonical_key TEXT UNIQUE NOT NULL,      -- e.g. "github.com/org/repo" or "github.com/org/repo#src/subpath"
  name TEXT NOT NULL,                      -- Server display name
  description TEXT,                        -- Extracted/curated description
  repo_url TEXT,                           -- Source code repository
  homepage_url TEXT,                       -- Documentation / homepage
  package_registry TEXT,                   -- 'npm', 'pypi', 'docker', 'none'
  package_name TEXT,                       -- Package identifier (e.g. '@modelcontextprotocol/server-postgres')
  install_command TEXT,                    -- e.g. 'npx -y @modelcontextprotocol/server-postgres'
  client_config TEXT,                      -- Complete claude_desktop_config / cursor JSON snippet
  transport TEXT DEFAULT 'stdio',          -- 'stdio', 'sse', 'streamable_http'
  remote_url TEXT,                         -- Hosted endpoint if remote
  stars INTEGER DEFAULT 0,                 -- GitHub stars
  forks INTEGER DEFAULT 0,                 -- GitHub forks
  open_issues INTEGER DEFAULT 0,           -- GitHub open issues count
  last_pushed_at TEXT,                     -- ISO timestamp of last commit
  token_cost_estimate INTEGER DEFAULT 0,   -- Total estimated token cost for client
  status TEXT DEFAULT 'active',            -- 'active', 'stale', 'flagged'
  official BOOLEAN DEFAULT 0,              -- 1 if by Anthropic / recognized org
  created_at TEXT DEFAULT (datetime('now')),
  updated_at TEXT DEFAULT (datetime('now'))
);

-- 2. Tools Table (Extracted capabilities per server)
CREATE TABLE IF NOT EXISTS tools (
  id TEXT PRIMARY KEY,
  server_id TEXT NOT NULL REFERENCES servers(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  description TEXT,
  input_schema TEXT,                       -- JSON string of tool parameters
  token_cost INTEGER DEFAULT 0,
  extraction_method TEXT DEFAULT 'readme', -- 'readme', 'manifest', 'static_ast', 'probe'
  created_at TEXT DEFAULT (datetime('now'))
);

-- 3. Sources Table (Provenance of where data came from)
CREATE TABLE IF NOT EXISTS sources (
  id TEXT PRIMARY KEY,
  server_id TEXT NOT NULL REFERENCES servers(id) ON DELETE CASCADE,
  kind TEXT NOT NULL,                      -- 'github', 'npm', 'pypi', 'probe'
  url TEXT NOT NULL,
  content_hash TEXT,
  fetched_at TEXT DEFAULT (datetime('now'))
);

-- 4. Sync Metadata (For tracking incremental delta crawl timestamps)
CREATE TABLE IF NOT EXISTS sync_meta (
  key TEXT PRIMARY KEY,
  value TEXT NOT NULL,
  updated_at TEXT DEFAULT (datetime('now'))
);

-- Indexes for fast filtering and ordering
CREATE INDEX IF NOT EXISTS idx_servers_stars ON servers(stars DESC);
CREATE INDEX IF NOT EXISTS idx_servers_last_pushed ON servers(last_pushed_at DESC);
CREATE INDEX IF NOT EXISTS idx_servers_registry ON servers(package_registry);
CREATE INDEX IF NOT EXISTS idx_servers_status ON servers(status);
CREATE INDEX IF NOT EXISTS idx_tools_server_id ON tools(server_id);
CREATE INDEX IF NOT EXISTS idx_sources_server_id ON sources(server_id);

-- 5. FTS5 Full-Text Search Virtual Table
CREATE VIRTUAL TABLE IF NOT EXISTS servers_fts USING fts5(
  name,
  description,
  package_name,
  repo_url,
  content='servers',
  content_rowid='rowid'
);

-- Triggers to keep FTS5 in sync with servers table
CREATE TRIGGER IF NOT EXISTS servers_ai AFTER INSERT ON servers BEGIN
  INSERT INTO servers_fts(rowid, name, description, package_name, repo_url)
  VALUES (new.rowid, new.name, new.description, new.package_name, new.repo_url);
END;

CREATE TRIGGER IF NOT EXISTS servers_ad AFTER DELETE ON servers BEGIN
  INSERT INTO servers_fts(servers_fts, rowid, name, description, package_name, repo_url)
  VALUES ('delete', old.rowid, old.name, old.description, old.package_name, old.repo_url);
END;

CREATE TRIGGER IF NOT EXISTS servers_au AFTER UPDATE ON servers BEGIN
  INSERT INTO servers_fts(servers_fts, rowid, name, description, package_name, repo_url)
  VALUES ('delete', old.rowid, old.name, old.description, old.package_name, old.repo_url);
  INSERT INTO servers_fts(rowid, name, description, package_name, repo_url)
  VALUES (new.rowid, new.name, new.description, new.package_name, new.repo_url);
END;

-- 6. Privacy-First Cookieless Analytics Events
CREATE TABLE IF NOT EXISTS analytics_events (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  project_id TEXT DEFAULT 'syft',
  visitor_id TEXT NOT NULL,                -- Daily rotated SHA-256 hash (0 cookies, 0 PII)
  event_name TEXT NOT NULL,                -- 'pageview', 'search', 'copy_config', 'copy_cli', etc.
  path TEXT NOT NULL,                      -- Page path (e.g. '/', '/server/postgres')
  referrer TEXT,                           -- Referrer domain or URL
  data TEXT,                               -- JSON string for metadata ({ query, results_count, client, ... })
  country TEXT,                            -- ISO country code from Cloudflare edge
  browser TEXT,                            -- Parsed browser family
  device TEXT,                             -- 'desktop', 'mobile', 'tablet'
  is_bot BOOLEAN DEFAULT 0,                -- 1 if detected bot/crawler
  created_at TEXT DEFAULT (datetime('now'))
);

CREATE INDEX IF NOT EXISTS idx_analytics_project_created ON analytics_events(project_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_analytics_event_name ON analytics_events(project_id, event_name, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_analytics_visitor ON analytics_events(project_id, visitor_id, created_at DESC);

