import React, { useState, useEffect, useRef } from 'react';
import { 
  Search, 
  Terminal, 
  Copy, 
  Check, 
  ExternalLink, 
  Star, 
  Cpu, 
  Layers, 
  ShieldCheck, 
  Clock, 
  SlidersHorizontal,
  Bot,
  X,
  AlertTriangle,
  Zap
} from 'lucide-react';
import { 
  ClientTarget, 
  generateClientSnippet, 
  detectEnvironmentVariables 
} from './config-generator';

interface Server {
  id: string;
  canonical_key: string;
  name: string;
  description: string;
  repo_url: string;
  homepage_url?: string;
  package_registry: string;
  package_name?: string;
  install_command?: string;
  client_config?: string;
  transport: string;
  stars: number;
  last_pushed_at?: string;
  token_cost_estimate: number;
  official: number;
  tools_count: number;
}

interface Stats {
  total_servers: number;
  total_tools: number;
  total_stars: number;
  last_sync: string | null;
}

const API_BASE = import.meta.env.VITE_API_URL || '';

const CATEGORIES = [
  { label: 'All', query: '' },
  { label: '🗄️ Databases', query: 'postgres OR sqlite OR database OR sql' },
  { label: '🛠️ Dev Tools', query: 'github OR git OR gitlab OR sentry' },
  { label: '🌐 Web Automation', query: 'puppeteer OR fetch OR brave OR browser' },
  { label: '🧠 AI & Memory', query: 'memory OR sequential OR reasoning' },
  { label: '💬 Productivity', query: 'slack OR notion OR linear OR jira' },
];

export default function App() {
  const [query, setQuery] = useState('');
  const [registryFilter, setRegistryFilter] = useState<string>('all');
  const [officialOnly, setOfficialOnly] = useState<boolean>(false);
  const [maxTokens, setMaxTokens] = useState<number | undefined>(undefined);
  const [sort, setSort] = useState<'relevance' | 'stars' | 'updated' | 'token_cost'>('stars');
  const [activeCategory, setActiveCategory] = useState<string>('All');
  
  const [servers, setServers] = useState<Server[]>([]);
  const [stats, setStats] = useState<Stats | null>(null);
  const [loading, setLoading] = useState<boolean>(true);
  const [copiedId, setCopiedId] = useState<string | null>(null);
  const [selectedServer, setSelectedServer] = useState<Server | null>(null);
  const [activeClientTab, setActiveClientTab] = useState<ClientTarget>('claude');
  const [agentModalOpen, setAgentModalOpen] = useState<boolean>(false);
  
  const searchInputRef = useRef<HTMLInputElement>(null);

  // Keyboard shortcut '/' to focus search
  useEffect(() => {
    const handleKeyDown = (e: KeyboardEvent) => {
      if (e.key === '/' && document.activeElement !== searchInputRef.current) {
        e.preventDefault();
        searchInputRef.current?.focus();
      }
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, []);

  // Fetch Stats
  useEffect(() => {
    fetch(`${API_BASE}/api/stats`)
      .then(res => res.json())
      .then(data => setStats(data))
      .catch(() => {});
  }, []);

  // Fetch Search Results
  useEffect(() => {
    setLoading(true);
    const params = new URLSearchParams();
    if (query.trim()) params.set('q', query.trim());
    if (registryFilter !== 'all') params.set('registry', registryFilter);
    if (officialOnly) params.set('official', 'true');
    if (maxTokens) params.set('max_token_cost', maxTokens.toString());
    params.set('sort', sort);

    fetch(`${API_BASE}/api/search?${params.toString()}`)
      .then(res => res.json())
      .then(data => {
        setServers(data.servers || []);
        setLoading(false);
      })
      .catch(err => {
        console.error(err);
        setLoading(false);
      });
  }, [query, registryFilter, officialOnly, maxTokens, sort]);

  const copyToClipboard = (text: string, id: string) => {
    navigator.clipboard.writeText(text);
    setCopiedId(id);
    setTimeout(() => setCopiedId(null), 2000);
  };

  const handleCategoryClick = (cat: typeof CATEGORIES[0]) => {
    setActiveCategory(cat.label);
    setQuery(cat.query);
  };

  const formatRelativeTime = (isoString?: string) => {
    if (!isoString) return 'recently';
    const date = new Date(isoString);
    const diffDays = Math.floor((Date.now() - date.getTime()) / (1000 * 60 * 60 * 24));
    if (diffDays <= 0) return 'today';
    if (diffDays === 1) return 'yesterday';
    if (diffDays < 30) return `${diffDays}d ago`;
    if (diffDays < 365) return `${Math.floor(diffDays / 30)}mo ago`;
    return `${Math.floor(diffDays / 365)}y ago`;
  };

  return (
    <div className="min-h-screen bg-[#0b0f17] text-slate-100 flex flex-col selection:bg-emerald-500 selection:text-black">
      {/* Top Navbar */}
      <header className="border-b border-slate-800/80 bg-[#0d131f]/70 backdrop-blur-md sticky top-0 z-30">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 h-16 flex items-center justify-between">
          <div className="flex items-center gap-3">
            <div className="w-9 h-9 rounded-xl bg-gradient-to-tr from-emerald-500 to-teal-400 flex items-center justify-center shadow-lg shadow-emerald-500/20">
              <Layers className="w-5 h-5 text-black stroke-[2.5]" />
            </div>
            <div>
              <span className="font-bold text-lg tracking-tight bg-gradient-to-r from-white via-slate-200 to-slate-400 bg-clip-text text-transparent">
                Syft
              </span>
              <span className="ml-2 text-xs font-mono text-emerald-400 bg-emerald-950/60 border border-emerald-500/30 px-2 py-0.5 rounded-full">
                MCP Search & Rez Guard
              </span>
            </div>
          </div>

          <div className="flex items-center gap-4 text-sm">
            {stats && (
              <div className="hidden md:flex items-center gap-3 text-xs text-slate-400 border border-slate-800 rounded-lg px-3 py-1.5 bg-slate-900/50">
                <span><strong className="text-white">{stats.total_servers}</strong> servers</span>
                <span className="text-slate-600">•</span>
                <span><strong className="text-white">{stats.total_tools}</strong> tools</span>
                <span className="text-slate-600">•</span>
                <span><strong className="text-white">{(stats.total_stars / 1000).toFixed(1)}k</strong> stars</span>
              </div>
            )}
            <button
              onClick={() => setAgentModalOpen(true)}
              className="flex items-center gap-2 px-3 py-1.5 rounded-lg bg-emerald-500/10 hover:bg-emerald-500/20 border border-emerald-500/30 text-emerald-300 text-xs font-medium transition"
            >
              <Bot className="w-3.5 h-3.5" />
              <span>Use in Claude / Cursor</span>
            </button>
          </div>
        </div>
      </header>

      {/* Hero Section */}
      <main className="flex-1 max-w-7xl mx-auto w-full px-4 sm:px-6 py-8">
        <div className="text-center max-w-3xl mx-auto mb-6 pt-2">
          <h1 className="text-3xl sm:text-4xl font-extrabold tracking-tight text-white mb-3">
            Search Engine for Model Context Protocol
          </h1>
          <p className="text-slate-400 text-sm sm:text-base">
            No login, no submission. Crawled directly from public repositories, registries, and conventions. Protected by <strong>Rez.js WebAssembly Self-Healing</strong>.
          </p>
        </div>

        {/* Curated Category Pills */}
        <div className="flex items-center justify-center flex-wrap gap-2 mb-6">
          {CATEGORIES.map(cat => (
            <button
              key={cat.label}
              onClick={() => handleCategoryClick(cat)}
              className={`px-3.5 py-1.5 rounded-full text-xs font-medium border transition ${
                activeCategory === cat.label
                  ? 'bg-emerald-500 text-black border-emerald-400 font-semibold shadow-md shadow-emerald-500/20'
                  : 'bg-slate-900/80 text-slate-300 border-slate-800 hover:border-slate-700 hover:text-white'
              }`}
            >
              {cat.label}
            </button>
          ))}
        </div>

        {/* Search Bar */}
        <div className="max-w-3xl mx-auto mb-6">
          <div className="relative group">
            <div className="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-400 group-focus-within:text-emerald-400 transition">
              <Search className="w-5 h-5" />
            </div>
            <input
              ref={searchInputRef}
              type="text"
              value={query}
              onChange={(e) => { setQuery(e.target.value); setActiveCategory('Custom'); }}
              placeholder="Search by keyword, tool, or capability (e.g. postgres, slack, brave-search, browser)..."
              className="w-full pl-12 pr-24 py-4 rounded-2xl bg-slate-900/90 border border-slate-700/80 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 text-white placeholder-slate-500 text-base shadow-xl outline-none transition font-sans"
            />
            <div className="absolute inset-y-0 right-0 pr-3 flex items-center gap-2">
              {query && (
                <button
                  onClick={() => { setQuery(''); setActiveCategory('All'); }}
                  className="p-1 hover:bg-slate-800 text-slate-400 hover:text-white rounded-lg transition"
                >
                  <X className="w-4 h-4" />
                </button>
              )}
              <kbd className="hidden sm:inline-block px-2 py-1 text-[11px] font-mono text-slate-400 bg-slate-800 border border-slate-700 rounded-md">
                /
              </kbd>
            </div>
          </div>

          {/* Filter Pills */}
          <div className="flex flex-wrap items-center justify-between gap-3 mt-4 text-xs">
            <div className="flex flex-wrap items-center gap-2">
              <button
                onClick={() => { setRegistryFilter('all'); setOfficialOnly(false); }}
                className={`px-3 py-1.5 rounded-lg border font-medium transition ${
                  registryFilter === 'all' && !officialOnly
                    ? 'bg-emerald-500/20 text-emerald-300 border-emerald-500/40'
                    : 'bg-slate-900/60 text-slate-400 border-slate-800 hover:border-slate-700 hover:text-slate-200'
                }`}
              >
                All Registries
              </button>
              <button
                onClick={() => setOfficialOnly(!officialOnly)}
                className={`px-3 py-1.5 rounded-lg border font-medium flex items-center gap-1.5 transition ${
                  officialOnly
                    ? 'bg-emerald-500/20 text-emerald-300 border-emerald-500/40'
                    : 'bg-slate-900/60 text-slate-400 border-slate-800 hover:border-slate-700 hover:text-slate-200'
                }`}
              >
                <ShieldCheck className="w-3.5 h-3.5 text-emerald-400" />
                Official Only
              </button>
              <button
                onClick={() => setRegistryFilter(registryFilter === 'npm' ? 'all' : 'npm')}
                className={`px-3 py-1.5 rounded-lg border font-medium transition ${
                  registryFilter === 'npm'
                    ? 'bg-emerald-500/20 text-emerald-300 border-emerald-500/40'
                    : 'bg-slate-900/60 text-slate-400 border-slate-800 hover:border-slate-700 hover:text-slate-200'
                }`}
              >
                npm (npx)
              </button>
              <button
                onClick={() => setRegistryFilter(registryFilter === 'pypi' ? 'all' : 'pypi')}
                className={`px-3 py-1.5 rounded-lg border font-medium transition ${
                  registryFilter === 'pypi'
                    ? 'bg-emerald-500/20 text-emerald-300 border-emerald-500/40'
                    : 'bg-slate-900/60 text-slate-400 border-slate-800 hover:border-slate-700 hover:text-slate-200'
                }`}
              >
                Python (uvx)
              </button>
              <button
                onClick={() => setMaxTokens(maxTokens ? undefined : 200)}
                className={`px-3 py-1.5 rounded-lg border font-medium flex items-center gap-1.5 transition ${
                  maxTokens
                    ? 'bg-emerald-500/20 text-emerald-300 border-emerald-500/40'
                    : 'bg-slate-900/60 text-slate-400 border-slate-800 hover:border-slate-700 hover:text-slate-200'
                }`}
              >
                <Cpu className="w-3.5 h-3.5 text-blue-400" />
                Low Token (&lt;200)
              </button>
            </div>

            {/* Sort Selector */}
            <div className="flex items-center gap-2 text-slate-400">
              <SlidersHorizontal className="w-3.5 h-3.5" />
              <span>Sort:</span>
              <select
                value={sort}
                onChange={(e) => setSort(e.target.value as any)}
                className="bg-slate-900 border border-slate-800 rounded-lg px-2.5 py-1 text-slate-200 text-xs outline-none focus:border-emerald-500"
              >
                <option value="stars">Most Stars</option>
                <option value="updated">Recently Updated</option>
                <option value="relevance">Best Match</option>
                <option value="token_cost">Lowest Token Cost</option>
              </select>
            </div>
          </div>
        </div>

        {/* Results Grid */}
        {loading ? (
          <div className="flex flex-col items-center justify-center py-20 text-slate-500">
            <div className="w-8 h-8 border-2 border-emerald-500 border-t-transparent rounded-full animate-spin mb-3"></div>
            <p className="text-sm font-mono">Searching edge index...</p>
          </div>
        ) : servers.length === 0 ? (
          <div className="text-center py-16 bg-slate-900/30 border border-slate-800/60 rounded-2xl max-w-xl mx-auto">
            <p className="text-slate-300 font-medium mb-1">No MCP servers found</p>
            <p className="text-xs text-slate-500 mb-4">Try clearing filters or selecting another category above.</p>
            <button
              onClick={() => { setQuery(''); setRegistryFilter('all'); setOfficialOnly(false); setMaxTokens(undefined); setActiveCategory('All'); }}
              className="px-4 py-2 bg-slate-800 hover:bg-slate-700 text-xs font-medium rounded-lg text-white transition"
            >
              Reset Filters
            </button>
          </div>
        ) : (
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
            {servers.map((server) => {
              const detectedEnv = detectEnvironmentVariables(server.name, server.description);
              const envKeys = Object.keys(detectedEnv);

              return (
                <div
                  key={server.id}
                  className="bg-slate-900/70 hover:bg-slate-900/90 border border-slate-800/80 hover:border-slate-700 rounded-2xl p-5 flex flex-col justify-between transition group shadow-sm hover:shadow-xl hover:shadow-black/40"
                >
                  <div>
                    {/* Top Badges */}
                    <div className="flex items-center justify-between gap-2 mb-2.5">
                      <div className="flex items-center gap-1.5 flex-wrap">
                        {server.official ? (
                          <span className="inline-flex items-center gap-1 text-[11px] font-semibold text-emerald-400 bg-emerald-950/60 border border-emerald-500/30 px-2 py-0.5 rounded-md">
                            <ShieldCheck className="w-3 h-3" /> Official
                          </span>
                        ) : null}
                        <span className="text-[11px] font-mono text-slate-400 bg-slate-800/80 px-2 py-0.5 rounded-md border border-slate-700/60">
                          {server.package_registry}
                        </span>
                        <span className="inline-flex items-center gap-1 text-[10px] font-mono text-teal-400 bg-teal-950/40 border border-teal-500/20 px-1.5 py-0.5 rounded">
                          <Zap className="w-2.5 h-2.5" /> Rez Ready
                        </span>
                      </div>

                      <div className="flex items-center gap-3 text-xs text-slate-400">
                        <span className="flex items-center gap-1 text-amber-400/90 font-mono">
                          <Star className="w-3.5 h-3.5 fill-amber-400/20" />
                          {server.stars > 1000 ? `${(server.stars / 1000).toFixed(1)}k` : server.stars}
                        </span>
                        <span className="flex items-center gap-1 text-slate-400 text-[11px]">
                          <Clock className="w-3 h-3" />
                          {formatRelativeTime(server.last_pushed_at)}
                        </span>
                      </div>
                    </div>

                    {/* Server Name & Repo link */}
                    <h3 className="font-bold text-base text-white group-hover:text-emerald-400 transition mb-1 flex items-center justify-between">
                      <span className="truncate">{server.name}</span>
                      {server.repo_url && (
                        <a
                          href={server.repo_url}
                          target="_blank"
                          rel="noreferrer"
                          className="text-slate-500 hover:text-white p-1 rounded-md transition"
                          title="View Repository"
                        >
                          <ExternalLink className="w-3.5 h-3.5" />
                        </a>
                      )}
                    </h3>

                    {/* Description */}
                    <p className="text-xs text-slate-400 line-clamp-2 mb-3 leading-relaxed">
                      {server.description || 'No description provided.'}
                    </p>

                    {/* Environment Variable Warning if detected */}
                    {envKeys.length > 0 && (
                      <div className="mb-3 flex items-center gap-1.5 text-[11px] text-amber-300 bg-amber-950/30 border border-amber-500/20 px-2.5 py-1 rounded-lg">
                        <AlertTriangle className="w-3 h-3 text-amber-400 shrink-0" />
                        <span className="truncate">Requires: <code className="font-mono">{envKeys[0]}</code>{envKeys.length > 1 ? ` +${envKeys.length - 1}` : ''}</span>
                      </div>
                    )}
                  </div>

                  {/* Footer & Actions */}
                  <div className="pt-3 border-t border-slate-800/80 space-y-2.5">
                    <div className="flex items-center justify-between text-[11px]">
                      <span className="text-slate-500 flex items-center gap-1">
                        <Cpu className="w-3 h-3 text-blue-400" />
                        <span>~{server.token_cost_estimate} tokens</span>
                      </span>
                      <button
                        onClick={() => setSelectedServer(server)}
                        className="text-emerald-400 hover:text-emerald-300 font-medium"
                      >
                        {server.tools_count > 0 ? `${server.tools_count} tools` : 'Inspect'} →
                      </button>
                    </div>

                    {/* Quick Copy Snippet */}
                    <button
                      onClick={() => copyToClipboard(generateClientSnippet('claude', {
                        name: server.name,
                        packageRegistry: server.package_registry,
                        packageName: server.package_name,
                        description: server.description
                      }), server.id)}
                      className="w-full flex items-center justify-center gap-2 py-2 px-3 rounded-xl bg-slate-800/90 hover:bg-emerald-500/20 border border-slate-700/80 hover:border-emerald-500/40 text-slate-200 hover:text-emerald-300 text-xs font-mono transition"
                    >
                      {copiedId === server.id ? (
                        <>
                          <Check className="w-3.5 h-3.5 text-emerald-400" />
                          <span className="text-emerald-400 font-semibold">Config Copied!</span>
                        </>
                      ) : (
                        <>
                          <Copy className="w-3.5 h-3.5 text-slate-400" />
                          <span>Copy Claude Config</span>
                        </>
                      )}
                    </button>
                  </div>
                </div>
              );
            })}
          </div>
        )}
      </main>

      {/* Multi-Client Detail Modal */}
      {selectedServer && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/75 backdrop-blur-sm animate-in fade-in">
          <div className="bg-[#111726] border border-slate-800 rounded-2xl max-w-2xl w-full max-h-[90vh] flex flex-col shadow-2xl overflow-hidden">
            <div className="p-6 border-b border-slate-800 flex items-start justify-between">
              <div>
                <div className="flex items-center gap-2 mb-1.5">
                  <h2 className="text-xl font-bold text-white">{selectedServer.name}</h2>
                  {selectedServer.official ? (
                    <span className="text-xs bg-emerald-950 border border-emerald-500/30 text-emerald-400 px-2 py-0.5 rounded-full font-medium">Official</span>
                  ) : null}
                  <span className="text-xs bg-teal-950 border border-teal-500/30 text-teal-300 px-2 py-0.5 rounded-full font-medium flex items-center gap-1">
                    <Zap className="w-3 h-3" /> Rez Self-Healing
                  </span>
                </div>
                <p className="text-xs text-slate-400 font-mono">{selectedServer.canonical_key}</p>
              </div>
              <button
                onClick={() => setSelectedServer(null)}
                className="p-1 rounded-lg text-slate-400 hover:text-white hover:bg-slate-800 transition"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            <div className="p-6 space-y-5 overflow-y-auto">
              {/* Description */}
              <div>
                <h4 className="text-xs font-semibold uppercase tracking-wider text-slate-400 mb-2">Description</h4>
                <p className="text-sm text-slate-300 leading-relaxed bg-slate-900/60 p-3.5 rounded-xl border border-slate-800">
                  {selectedServer.description}
                </p>
              </div>

              {/* 1-Line CLI Command */}
              <div>
                <div className="flex items-center justify-between mb-1.5">
                  <h4 className="text-xs font-semibold uppercase tracking-wider text-slate-400 flex items-center gap-1.5">
                    <Terminal className="w-3.5 h-3.5 text-emerald-400" />
                    <span>Instant Install CLI</span>
                  </h4>
                  <button
                    onClick={() => copyToClipboard(`npx syft add ${selectedServer.name.toLowerCase().replace(/^(mcp-server-|mcp-)/, '')}`, 'cli-cmd')}
                    className="text-xs text-emerald-400 hover:text-emerald-300 font-mono flex items-center gap-1"
                  >
                    {copiedId === 'cli-cmd' ? <Check className="w-3.5 h-3.5" /> : <Copy className="w-3.5 h-3.5" />}
                    <span>{copiedId === 'cli-cmd' ? 'Copied' : 'Copy'}</span>
                  </button>
                </div>
                <div className="p-3 bg-slate-950 border border-slate-800 rounded-xl text-emerald-400 font-mono text-xs flex items-center justify-between">
                  <code>npx syft add {selectedServer.name.toLowerCase().replace(/^(mcp-server-|mcp-)/, '')}</code>
                </div>
              </div>

              {/* Multi-Client Config Tabs */}
              <div>
                <div className="flex items-center justify-between mb-2">
                  <h4 className="text-xs font-semibold uppercase tracking-wider text-slate-400">Client Configuration</h4>
                  <button
                    onClick={() => {
                      const snippet = generateClientSnippet(activeClientTab, {
                        name: selectedServer.name,
                        packageRegistry: selectedServer.package_registry,
                        packageName: selectedServer.package_name,
                        description: selectedServer.description
                      });
                      copyToClipboard(snippet, 'modal-cfg');
                    }}
                    className="text-xs text-emerald-400 hover:text-emerald-300 flex items-center gap-1 font-mono"
                  >
                    {copiedId === 'modal-cfg' ? <Check className="w-3.5 h-3.5" /> : <Copy className="w-3.5 h-3.5" />}
                    <span>{copiedId === 'modal-cfg' ? 'Copied' : 'Copy Snippet'}</span>
                  </button>
                </div>

                {/* Target Tabs */}
                <div className="flex items-center gap-1 p-1 bg-slate-950 border border-slate-800 rounded-xl mb-3 text-xs">
                  <button
                    onClick={() => setActiveClientTab('claude')}
                    className={`flex-1 py-1.5 px-2 rounded-lg font-medium transition ${
                      activeClientTab === 'claude' ? 'bg-slate-800 text-white shadow-sm' : 'text-slate-400 hover:text-slate-200'
                    }`}
                  >
                    Claude Desktop
                  </button>
                  <button
                    onClick={() => setActiveClientTab('cursor')}
                    className={`flex-1 py-1.5 px-2 rounded-lg font-medium transition ${
                      activeClientTab === 'cursor' ? 'bg-slate-800 text-white shadow-sm' : 'text-slate-400 hover:text-slate-200'
                    }`}
                  >
                    Cursor (.cursor/mcp.json)
                  </button>
                  <button
                    onClick={() => setActiveClientTab('zed')}
                    className={`flex-1 py-1.5 px-2 rounded-lg font-medium transition ${
                      activeClientTab === 'zed' ? 'bg-slate-800 text-white shadow-sm' : 'text-slate-400 hover:text-slate-200'
                    }`}
                  >
                    Zed
                  </button>
                  <button
                    onClick={() => setActiveClientTab('claude-cli')}
                    className={`flex-1 py-1.5 px-2 rounded-lg font-medium transition ${
                      activeClientTab === 'claude-cli' ? 'bg-slate-800 text-white shadow-sm' : 'text-slate-400 hover:text-slate-200'
                    }`}
                  >
                    Claude Code CLI
                  </button>
                </div>

                {/* Generated Snippet */}
                <pre className="p-4 rounded-xl bg-slate-950 border border-slate-800/80 text-emerald-400 font-mono text-xs overflow-x-auto max-h-52">
                  {generateClientSnippet(activeClientTab, {
                    name: selectedServer.name,
                    packageRegistry: selectedServer.package_registry,
                    packageName: selectedServer.package_name,
                    description: selectedServer.description
                  })}
                </pre>
              </div>

              {/* Environment Variables Warning */}
              {Object.keys(detectEnvironmentVariables(selectedServer.name, selectedServer.description)).length > 0 && (
                <div className="p-3.5 rounded-xl bg-amber-950/20 border border-amber-500/20 text-xs">
                  <div className="flex items-center gap-1.5 text-amber-300 font-medium mb-1">
                    <AlertTriangle className="w-4 h-4 text-amber-400" />
                    <span>Required Credentials Notice</span>
                  </div>
                  <p className="text-slate-400 mb-2 leading-relaxed">
                    This server requires external credentials or connections. Replace the placeholder values in the snippet with your actual API keys.
                  </p>
                  <div className="space-y-1 font-mono text-[11px] text-amber-200/80">
                    {Object.entries(detectEnvironmentVariables(selectedServer.name, selectedServer.description)).map(([k, v]) => (
                      <div key={k} className="flex items-center justify-between bg-slate-950/60 px-2 py-1 rounded">
                        <span>{k}</span>
                        <span className="text-slate-500">{v}</span>
                      </div>
                    ))}
                  </div>
                </div>
              )}
            </div>

            <div className="p-4 border-t border-slate-800 bg-slate-900/40 flex justify-end gap-3">
              <a
                href={selectedServer.repo_url}
                target="_blank"
                rel="noreferrer"
                className="px-4 py-2 rounded-xl bg-slate-800 hover:bg-slate-700 text-xs font-medium text-white transition flex items-center gap-1.5"
              >
                <span>View on GitHub</span>
                <ExternalLink className="w-3 h-3" />
              </a>
              <button
                onClick={() => setSelectedServer(null)}
                className="px-4 py-2 rounded-xl bg-emerald-500 hover:bg-emerald-400 text-xs font-semibold text-black transition"
              >
                Done
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Agent MCP Connection Modal */}
      {agentModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/70 backdrop-blur-sm animate-in fade-in">
          <div className="bg-[#111726] border border-slate-800 rounded-2xl max-w-xl w-full p-6 shadow-2xl">
            <div className="flex items-center justify-between mb-4">
              <div className="flex items-center gap-2">
                <Bot className="w-5 h-5 text-emerald-400" />
                <h3 className="text-lg font-bold text-white">Connect Agent to MCP Search</h3>
              </div>
              <button
                onClick={() => setAgentModalOpen(false)}
                className="p-1 text-slate-400 hover:text-white"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            <p className="text-xs text-slate-300 mb-4 leading-relaxed">
              You can connect Claude Desktop or Cursor directly to Syft. Your agent will gain the <code className="text-emerald-400 bg-slate-900 px-1 py-0.5 rounded">search_mcp_servers</code> tool to autonomously find and load MCP tools on demand!
            </p>

            <div className="mb-4">
              <div className="flex items-center justify-between mb-1.5 text-xs text-slate-400">
                <span>Add to claude_desktop_config.json:</span>
                <button
                  onClick={() => copyToClipboard(`{\n  "mcpServers": {\n    "syft": {\n      "url": "https://syft.spectrust-mcp.workers.dev/mcp"\n    }\n  }\n}`, 'agent-cfg')}
                  className="text-emerald-400 hover:text-emerald-300 font-mono flex items-center gap-1"
                >
                  <Copy className="w-3 h-3" /> Copy
                </button>
              </div>
              <pre className="p-3 bg-slate-950 border border-slate-800 rounded-xl text-emerald-400 font-mono text-xs overflow-x-auto">
{`{
  "mcpServers": {
    "syft": {
      "url": "https://syft.spectrust-mcp.workers.dev/mcp"
    }
  }
}`}
              </pre>
            </div>

            <div className="flex justify-end">
              <button
                onClick={() => setAgentModalOpen(false)}
                className="px-4 py-2 bg-emerald-500 hover:bg-emerald-400 text-black text-xs font-semibold rounded-xl transition"
              >
                Got it
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Footer */}
      <footer className="border-t border-slate-900 bg-[#090d14] py-8 text-center text-xs text-slate-500">
        <p>Built with Cloudflare Workers + D1 • Automated Delta Crawling • Rez.js WASM Resilience</p>
      </footer>
    </div>
  );
}
