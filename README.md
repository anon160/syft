# MCP Search Engine

A no-login, no-submission, crawler-first search engine and discovery platform for **Model Context Protocol (MCP)** servers. Built for human developers and autonomous AI agents.

---

## 🏗 Architecture

```
                                  ┌───► Cloudflare Pages (Web UI)
                                  │     • Instant search with FTS5
                                  │     • 1-Click "Copy Claude Config"
                                  │     • Token cost & maintenance ranking
                                  │
[GitHub API + npm]                ├───► Cloudflare Worker (Search API)
        │                         │     • GET /api/search?q=postgres
        │                         │     • GET /api/servers/:id
        ▼                         │     • GET /api/stats
[Local Backfill / Delta Cron] ───► Cloudflare D1 (SQLite + FTS5)
                                  │     • servers, tools, sources, sync_meta
                                  │
                                  └───► Remote MCP Server Endpoint (/mcp)
                                        • Allows Claude & Cursor agents to 
                                          dynamically search and discover tools
```

### Components

1. **`backfill/`**: High-performance local harvester script.
   - Crawls GitHub topics (`mcp-server`) and npm registry (`keywords:mcp-server`).
   - Unpacks monorepos (e.g. `@modelcontextprotocol/servers`) into distinct server records.
   - Parses READMEs for tools and estimates agent context token costs.
   - Generates `seed.json` and `seed.sql` for instant local or remote D1 imports.
   - Supports direct batch synchronization to the Worker API (`POST /api/internal/sync`).

2. **`worker/`**: Serverless edge API & incremental delta crawler running on Cloudflare Workers.
   - Built with Hono and Cloudflare D1.
   - SQLite FTS5 full-text search with BM25 ranking, star boosts, and official Anthropic verification boosts.
   - **Daily Delta Cron**: Queries `pushed:>yesterday` on GitHub to fetch newly created/updated servers with only 1–3 subrequests per day.
   - **Remote MCP Endpoint**: Implements `tools/list` and `tools/call` for `search_mcp_servers` so AI agents can query the search engine at runtime.

3. **`frontend/`**: Modern, fast web application for Cloudflare Pages.
   - Vite + React + TypeScript + Tailwind CSS.
   - Filter by Registry (`npm` / `pypi`), Official Anthropic servers, or Token Cost budget (<200 tokens).
   - 1-Click ready-to-paste `claude_desktop_config.json` snippet copy.

---

## 🚀 Quick Start

### 1. Ingest Data Locally (Backfill)

Run the crawler on your local machine to harvest the initial index of MCP servers:

```bash
cd backfill
npm install
# Crawl GitHub and npm, export to seed.sql and seed.json
npm start -- --pages=2
```

### 2. Initialize Local D1 Database & Load Seed

```bash
cd worker
npm install
# 1. Initialize schema and FTS5 tables
npm run d1:init
# 2. Seed with harvested data
npx wrangler d1 execute mcp-search-db --local --file=../backfill/data/seed.sql
```

### 3. Start the API Worker

```bash
npm run dev
# Worker starts at http://localhost:8787
```

### 4. Start the Frontend

```bash
cd ../frontend
npm install
npm run dev
# Frontend runs at http://localhost:3000 (proxies /api to worker)
```

---

## ☁️ Deploying to Cloudflare (Free Tier, 100% Closed-Source)

You don't need GitHub Actions or a public repository. Deploy directly from your machine:

### 1. Create Remote D1 Database

```bash
cd worker
npx wrangler d1 create mcp-search-db
# Copy the database_id into worker/wrangler.jsonc
```

### 2. Initialize Remote D1 & Seed

```bash
npm run d1:init:remote
npx wrangler d1 execute mcp-search-db --remote --file=../backfill/data/seed.sql
```

### 3. Deploy Worker

```bash
npm run deploy
```

### 4. Deploy Frontend to Cloudflare Pages

```bash
cd ../frontend
npm run build
npx wrangler pages deploy dist --project-name=mcp-search
```

---

## 🤖 Using as an MCP Server in Claude Desktop / Cursor

Add this to your `claude_desktop_config.json` to enable your agent to search for MCP tools dynamically:

```json
{
  "mcpServers": {
    "mcp-search": {
      "command": "npx",
      "args": ["-y", "mcp-search-api"]
    }
  }
}
```
