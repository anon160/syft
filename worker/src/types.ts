export interface Env {
  DB: D1Database;
  SYNC_SECRET?: string;
  GITHUB_TOKEN?: string;
  GITHUB_REPOSITORY?: string;
  GEMINI_API_KEY?: string;
  ASSETS?: Fetcher;
}

export interface ServerRecord {
  id: string;
  canonical_key: string;
  name: string;
  description: string | null;
  repo_url: string | null;
  homepage_url: string | null;
  package_registry: 'npm' | 'pypi' | 'docker' | 'none';
  package_name: string | null;
  install_command: string | null;
  client_config: string | null;
  transport: 'stdio' | 'sse' | 'streamable_http';
  remote_url: string | null;
  stars: number;
  forks: number;
  open_issues: number;
  last_pushed_at: string | null;
  token_cost_estimate: number;
  status: 'active' | 'stale' | 'flagged';
  official: number; // 0 or 1
  created_at?: string;
  updated_at?: string;
}

export interface ToolRecord {
  id: string;
  server_id: string;
  name: string;
  description: string | null;
  input_schema: string | null; // JSON string
  token_cost: number;
  extraction_method: 'readme' | 'manifest' | 'static_ast' | 'probe';
  created_at?: string;
}

export interface IngestServerPayload {
  server: Omit<ServerRecord, 'created_at' | 'updated_at'>;
  tools?: Array<Omit<ToolRecord, 'created_at' | 'server_id'>>;
  source?: {
    kind: string;
    url: string;
    content_hash?: string;
  };
}

export interface SearchQuery {
  q?: string;
  registry?: string;
  official?: string; // 'true' | 'false'
  sort?: 'relevance' | 'stars' | 'updated' | 'token_cost';
  max_token_cost?: number;
  limit?: number;
  page?: number;
}
