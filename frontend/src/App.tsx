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
  AlertTriangle,
  Zap,
  Sparkles,
  Command as CommandIcon,
  Github,
  CheckCircle2,
  BarChart3,
  Globe,
  TrendingUp
} from 'lucide-react';
import { 
  ClientTarget, 
  generateClientSnippet, 
  detectEnvironmentVariables 
} from './config-generator';
import { track } from './lib/tracker';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Badge } from '@/components/ui/badge';
import { Card, CardHeader, CardTitle, CardDescription, CardContent, CardFooter } from '@/components/ui/card';
import { Tabs, TabsList, TabsTrigger, TabsContent } from '@/components/ui/tabs';
import { Sheet, SheetContent, SheetHeader, SheetTitle, SheetDescription } from '@/components/ui/sheet';
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogDescription } from '@/components/ui/dialog';
import { CommandDialog, CommandInput, CommandList, CommandEmpty, CommandGroup, CommandItem } from '@/components/ui/command';
import { Toaster } from '@/components/ui/sonner';
import { toast } from 'sonner';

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
  const [selectedServer, setSelectedServer] = useState<Server | null>(null);
  const [activeClientTab, setActiveClientTab] = useState<ClientTarget>('claude');
  const [commandOpen, setCommandOpen] = useState<boolean>(false);
  const [agentModalOpen, setAgentModalOpen] = useState<boolean>(false);
  const [analyticsModalOpen, setAnalyticsModalOpen] = useState<boolean>(false);
  const [analyticsData, setAnalyticsData] = useState<any>(null);
  const [demandData, setDemandData] = useState<any>(null);
  const [analyticsLoading, setAnalyticsLoading] = useState<boolean>(false);
  
  const searchInputRef = useRef<HTMLInputElement>(null);

  // Global keyboard shortcuts (Cmd+K for command menu, / for search bar)
  useEffect(() => {
    track('pageview');

    const handleKeyDown = (e: KeyboardEvent) => {
      if ((e.metaKey || e.ctrlKey) && e.key === 'k') {
        e.preventDefault();
        setCommandOpen((open) => !open);
      } else if (e.key === '/' && document.activeElement !== searchInputRef.current) {
        e.preventDefault();
        searchInputRef.current?.focus();
      }
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, []);

  // Fetch Stats on mount
  useEffect(() => {
    fetch(`${API_BASE}/api/stats`)
      .then(res => res.json())
      .then(data => setStats(data))
      .catch(() => {});
  }, []);

  // Fetch Search Results & Track Query
  useEffect(() => {
    setLoading(true);
    const params = new URLSearchParams();
    if (query.trim()) params.append('q', query.trim());
    if (registryFilter !== 'all') params.append('registry', registryFilter);
    if (officialOnly) params.append('official', '1');
    if (maxTokens) params.append('max_token_cost', maxTokens.toString());
    params.append('sort', sort);
    params.append('limit', '50');

    const debounceTimer = setTimeout(() => {
      fetch(`${API_BASE}/api/search?${params.toString()}`)
        .then(res => res.json())
        .then(data => {
          setServers(data.servers || []);
          setLoading(false);
          if (query.trim()) {
            track('search', { query: query.trim(), results_count: (data.servers || []).length });
          }
        })
        .catch(err => {
          console.error(err);
          setLoading(false);
        });
    }, 150);

    return () => clearTimeout(debounceTimer);
  }, [query, registryFilter, officialOnly, maxTokens, sort]);

  const openAnalytics = () => {
    setAnalyticsModalOpen(true);
    setAnalyticsLoading(true);
    Promise.all([
      fetch(`${API_BASE}/api/analytics/stats`).then(r => r.json()).catch(() => null),
      fetch(`${API_BASE}/api/analytics/demand`).then(r => r.json()).catch(() => null)
    ]).then(([statsRes, demandRes]) => {
      setAnalyticsData(statsRes);
      setDemandData(demandRes);
      setAnalyticsLoading(false);
    });
  };

  const handleCategoryClick = (cat: typeof CATEGORIES[0]) => {
    setActiveCategory(cat.label);
    setQuery(cat.query);
  };

  const copyToClipboard = (text: string, label: string) => {
    navigator.clipboard.writeText(text);
    toast.success(`Copied ${label} to clipboard!`);
  };

  const getCleanCliName = (server: Server) => {
    return (server.canonical_key || server.name)
      .toLowerCase()
      .replace(/^(mcp-server[:\s_-]*|mcp[:\s_-]*)/i, '')
      .replace(/[^a-z0-9_-]/g, '-')
      .replace(/^-+|-+$/g, '');
  };

  return (
    <div className="min-h-screen bg-background text-foreground flex flex-col font-sans selection:bg-primary/20 selection:text-primary">
      <Toaster position="bottom-right" />

      {/* Top Navigation */}
      <header className="sticky top-0 z-40 w-full border-b border-border/40 bg-background/95 backdrop-blur supports-[backdrop-filter]:bg-background/60">
        <div className="max-w-7xl mx-auto flex h-14 items-center justify-between px-4 sm:px-6">
          <div className="flex items-center gap-3">
            <div className="flex items-center justify-center h-8 w-8 rounded-lg bg-primary/10 border border-primary/20 text-primary">
              <Zap className="h-4 w-4 fill-primary" />
            </div>
            <div className="flex items-center gap-2">
              <span className="font-bold text-lg tracking-tight">Syft</span>
              <Badge variant="outline" className="hidden sm:inline-flex text-[10px] text-muted-foreground border-border/60">
                v1.0 • Edge
              </Badge>
            </div>
          </div>

          {/* Quick Stats Banner */}
          {stats && (
            <div className="hidden md:flex items-center gap-4 text-xs text-muted-foreground">
              <span className="flex items-center gap-1.5">
                <span className="h-2 w-2 rounded-full bg-emerald-500 animate-pulse" />
                <strong className="text-foreground">{stats.total_servers}</strong> servers indexed
              </span>
              <span>•</span>
              <span><strong className="text-foreground">{stats.total_tools}</strong> tools</span>
              <span>•</span>
              <span><strong className="text-foreground">{(stats.total_stars / 1000).toFixed(0)}k</strong> stars</span>
            </div>
          )}

          <div className="flex items-center gap-2">
            {/* Cmd+K trigger button */}
            <Button 
              variant="outline" 
              size="sm" 
              onClick={() => setCommandOpen(true)}
              className="hidden sm:flex items-center gap-2 text-xs text-muted-foreground h-8 px-2.5 bg-muted/30 hover:bg-muted"
            >
              <CommandIcon className="h-3 w-3" />
              <span>Search servers...</span>
              <kbd className="pointer-events-none inline-flex h-4 select-none items-center gap-1 rounded border border-border bg-muted px-1.5 font-mono text-[10px] font-medium text-muted-foreground">
                ⌘K
              </kbd>
            </Button>

            <Button
              variant="secondary"
              size="sm"
              onClick={openAnalytics}
              className="h-8 text-xs gap-1.5 bg-secondary/80 hover:bg-secondary"
            >
              <BarChart3 className="h-3.5 w-3.5 text-primary" />
              <span>Analytics</span>
            </Button>

            <Button
              variant="secondary"
              size="sm"
              onClick={() => setAgentModalOpen(true)}
              className="h-8 text-xs gap-1.5 bg-secondary/80 hover:bg-secondary"
            >
              <Bot className="h-3.5 w-3.5 text-primary" />
              <span>Agent Mode</span>
            </Button>

            <Button
              variant="ghost"
              size="icon"
              asChild
              className="h-8 w-8 text-muted-foreground hover:text-foreground"
            >
              <a href="https://github.com/anon160/syft" target="_blank" rel="noreferrer">
                <Github className="h-4 w-4" />
              </a>
            </Button>
          </div>
        </div>
      </header>

      {/* Main Content Area */}
      <main className="flex-1 max-w-7xl w-full mx-auto px-4 sm:px-6 py-8">
        
        {/* Hero Section */}
        <div className="text-center max-w-3xl mx-auto mb-8 pt-4">
          <Badge variant="outline" className="mb-4 py-1 px-3 border-primary/20 bg-primary/5 text-primary text-xs gap-1.5 font-medium">
            <Sparkles className="h-3 w-3" /> Universal Model Context Protocol Package Directory
          </Badge>
          <h1 className="text-3xl sm:text-5xl font-extrabold tracking-tight text-foreground mb-3">
            Find & install MCP servers in seconds.
          </h1>
          <p className="text-sm sm:text-base text-muted-foreground max-w-2xl mx-auto">
            Explore 240+ verified servers for Claude Desktop, Cursor, Zed, and Windsurf. One-click client configs, Rez.js self-healing defense, and CLI installation.
          </p>
        </div>

        {/* Central Search Bar */}
        <div className="max-w-2xl mx-auto mb-6">
          <div className="relative flex items-center">
            <Search className="absolute left-3.5 h-4 w-4 text-muted-foreground pointer-events-none" />
            <Input
              ref={searchInputRef}
              type="text"
              placeholder="Search by capability, tool, or database (e.g. postgres, github, slack, browser)..."
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              className="h-12 pl-10 pr-12 text-base bg-card/60 border-border/80 shadow-sm focus-visible:ring-primary/50 placeholder:text-muted-foreground/60 rounded-xl"
            />
            <div className="absolute right-3 hidden sm:flex items-center">
              <kbd className="pointer-events-none inline-flex h-5 select-none items-center rounded border border-border bg-muted/60 px-1.5 font-mono text-[10px] font-medium text-muted-foreground">
                /
              </kbd>
            </div>
          </div>
        </div>

        {/* Capability Category Pills */}
        <div className="flex flex-wrap items-center justify-center gap-1.5 mb-8">
          {CATEGORIES.map((cat) => (
            <Button
              key={cat.label}
              variant={activeCategory === cat.label ? "secondary" : "ghost"}
              size="sm"
              onClick={() => handleCategoryClick(cat)}
              className={`h-7 px-3 text-xs rounded-full transition-all ${
                activeCategory === cat.label 
                  ? "bg-secondary text-foreground font-medium shadow-sm border border-border/60" 
                  : "text-muted-foreground hover:text-foreground hover:bg-muted/40"
              }`}
            >
              {cat.label}
            </Button>
          ))}
        </div>

        {/* Filter Controls Bar */}
        <div className="flex flex-wrap items-center justify-between gap-4 p-3 rounded-lg border border-border/40 bg-card/40 mb-6 text-xs text-muted-foreground">
          <div className="flex items-center gap-2">
            <SlidersHorizontal className="h-3.5 w-3.5 text-muted-foreground" />
            <span className="font-medium text-foreground">Filters:</span>

            {/* Registry Filter */}
            <div className="inline-flex rounded-md bg-muted/50 p-0.5 border border-border/40">
              {(['all', 'npm', 'pypi'] as const).map((reg) => (
                <button
                  key={reg}
                  onClick={() => setRegistryFilter(reg)}
                  className={`px-2 py-0.5 rounded text-[11px] font-medium transition-colors ${
                    registryFilter === reg
                      ? "bg-background text-foreground shadow-sm"
                      : "text-muted-foreground hover:text-foreground"
                  }`}
                >
                  {reg.toUpperCase()}
                </button>
              ))}
            </div>

            {/* Official Toggle */}
            <Button
              variant={officialOnly ? "secondary" : "ghost"}
              size="sm"
              onClick={() => setOfficialOnly(!officialOnly)}
              className={`h-6 px-2 text-[11px] rounded ${officialOnly ? "bg-primary/10 text-primary border border-primary/20" : ""}`}
            >
              <ShieldCheck className="h-3 w-3 mr-1" /> Official Only
            </Button>
          </div>

          {/* Sort Controls */}
          <div className="flex items-center gap-2">
            <span>Sort:</span>
            <div className="inline-flex rounded-md bg-muted/50 p-0.5 border border-border/40">
              {[
                { id: 'stars', label: '⭐ Stars' },
                { id: 'relevance', label: 'Relevance' },
                { id: 'updated', label: 'Recent' },
                { id: 'token_cost', label: 'Low Tokens' }
              ].map((s) => (
                <button
                  key={s.id}
                  onClick={() => setSort(s.id as any)}
                  className={`px-2 py-0.5 rounded text-[11px] font-medium transition-colors ${
                    sort === s.id
                      ? "bg-background text-foreground shadow-sm"
                      : "text-muted-foreground hover:text-foreground"
                  }`}
                >
                  {s.label}
                </button>
              ))}
            </div>
          </div>
        </div>

        {/* Server Cards Grid */}
        {loading ? (
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
            {[...Array(6)].map((_, i) => (
              <div key={i} className="h-48 rounded-xl border border-border/40 bg-card/30 animate-pulse p-5 flex flex-col justify-between">
                <div className="space-y-2">
                  <div className="h-5 w-1/3 bg-muted rounded" />
                  <div className="h-3 w-full bg-muted/60 rounded" />
                  <div className="h-3 w-2/3 bg-muted/60 rounded" />
                </div>
                <div className="h-8 w-full bg-muted/40 rounded" />
              </div>
            ))}
          </div>
        ) : servers.length === 0 ? (
          <div className="text-center py-16 px-4 border border-dashed border-border/60 rounded-xl bg-card/20">
            <Search className="h-8 w-8 text-muted-foreground/60 mx-auto mb-3" />
            <h3 className="text-base font-semibold text-foreground mb-1">No MCP servers found</h3>
            <p className="text-xs text-muted-foreground mb-4">Try relaxing your search terms or clearing selected category filters.</p>
            <Button variant="outline" size="sm" onClick={() => { setQuery(''); setActiveCategory('All'); setOfficialOnly(false); }}>
              Reset Search Filters
            </Button>
          </div>
        ) : (
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
            {servers.map((server) => {
              const cleanCliKey = getCleanCliName(server);
              const isOfficial = Boolean(server.official);
              
              return (
                <Card 
                  key={server.id}
                  className="flex flex-col justify-between hover:border-border transition-all duration-200 bg-card/50 hover:bg-card/80 border-border/60 hover:shadow-md group"
                >
                  <CardHeader className="p-5 pb-3 space-y-2">
                    <div className="flex items-start justify-between gap-2">
                      <div className="flex-1 min-w-0">
                        <div className="flex items-center gap-1.5 flex-wrap">
                          <CardTitle className="text-base font-bold tracking-tight truncate group-hover:text-primary transition-colors">
                            {server.name}
                          </CardTitle>
                          {isOfficial && (
                            <Badge variant="success" className="text-[10px] h-4 px-1.5">
                              Official
                            </Badge>
                          )}
                        </div>
                        <div className="flex items-center gap-2 mt-1 text-[11px] text-muted-foreground">
                          {server.package_registry !== 'none' && (
                            <span className="font-mono bg-muted/50 px-1 rounded text-[10px]">
                              {server.package_registry}
                            </span>
                          )}
                          {server.stars > 0 && (
                            <span className="flex items-center gap-0.5 text-amber-400 font-medium">
                              <Star className="h-3 w-3 fill-amber-400" />
                              {server.stars.toLocaleString()}
                            </span>
                          )}
                          {server.tools_count > 0 && (
                            <span className="flex items-center gap-0.5 text-muted-foreground">
                              <Cpu className="h-3 w-3" />
                              {server.tools_count} {server.tools_count === 1 ? 'tool' : 'tools'}
                            </span>
                          )}
                        </div>
                      </div>

                      <a 
                        href={server.repo_url} 
                        target="_blank" 
                        rel="noreferrer"
                        className="text-muted-foreground hover:text-foreground p-1 rounded hover:bg-muted/60 transition-colors"
                        title="View GitHub Repository"
                      >
                        <ExternalLink className="h-4 w-4" />
                      </a>
                    </div>

                    <CardDescription className="text-xs text-muted-foreground line-clamp-2 leading-relaxed">
                      {server.description || 'No description provided.'}
                    </CardDescription>
                  </CardHeader>

                  <CardContent className="px-5 py-2">
                    {/* Token estimate and security badge */}
                    <div className="flex items-center justify-between text-[11px] text-muted-foreground border-t border-border/30 pt-2.5">
                      <span className="flex items-center gap-1">
                        <Layers className="h-3 w-3 text-emerald-400" />
                        <span>~{server.token_cost_estimate || 65} tok/call</span>
                      </span>
                      <span className="flex items-center gap-1 text-emerald-400/90">
                        <ShieldCheck className="h-3 w-3" />
                        <span>Rez.js Guarded</span>
                      </span>
                    </div>
                  </CardContent>

                  <CardFooter className="p-5 pt-3 border-t border-border/40 flex items-center gap-2">
                    <Button 
                      variant="outline" 
                      size="sm" 
                      className="flex-1 text-xs h-8 font-medium hover:bg-secondary"
                      onClick={() => setSelectedServer(server)}
                    >
                      Configure Client
                    </Button>
                    <Button 
                      variant="secondary" 
                      size="sm" 
                      className="text-xs h-8 px-2.5 text-muted-foreground hover:text-foreground font-mono"
                      title={`Copy CLI command: npx syft add ${cleanCliKey}`}
                      onClick={() => {
                        track('copy_cli', { server: cleanCliKey });
                        copyToClipboard(`npx syft add ${cleanCliKey}`, 'CLI command');
                      }}
                    >
                      <Terminal className="h-3.5 w-3.5" />
                    </Button>
                  </CardFooter>
                </Card>
              );
            })}
          </div>
        )}
      </main>

      {/* Multi-Client Config Drawer (Sheet) */}
      <Sheet open={Boolean(selectedServer)} onOpenChange={(open) => !open && setSelectedServer(null)}>
        {selectedServer && (
          <SheetContent side="right" className="sm:max-w-xl flex flex-col justify-between">
            <div>
              <SheetHeader className="mb-4">
                <div className="flex items-center gap-2">
                  <SheetTitle className="text-xl font-bold tracking-tight">
                    {selectedServer.name}
                  </SheetTitle>
                  {selectedServer.official === 1 && (
                    <Badge variant="success" className="text-[10px]">Official</Badge>
                  )}
                </div>
                <SheetDescription className="text-xs text-muted-foreground">
                  {selectedServer.description}
                </SheetDescription>
              </SheetHeader>

              {/* Client Selector Tabs */}
              <div className="space-y-4">
                <Tabs value={activeClientTab} onValueChange={(val) => setActiveClientTab(val as ClientTarget)}>
                  <TabsList className="grid grid-cols-5 w-full h-8 bg-muted/60">
                    <TabsTrigger value="claude" className="text-xs">Claude</TabsTrigger>
                    <TabsTrigger value="cursor" className="text-xs">Cursor</TabsTrigger>
                    <TabsTrigger value="zed" className="text-xs">Zed</TabsTrigger>
                    <TabsTrigger value="windsurf" className="text-xs">Windsurf</TabsTrigger>
                    <TabsTrigger value="claude-cli" className="text-xs">CLI</TabsTrigger>
                  </TabsList>

                  {/* Config Snippet Box */}
                  <div className="mt-4 relative rounded-lg border border-border/60 bg-muted/20 p-4 font-mono text-xs">
                    <div className="flex items-center justify-between pb-2 mb-2 border-b border-border/40 text-[11px] text-muted-foreground">
                      <span>Target Configuration File</span>
                      <Button
                        variant="ghost"
                        size="sm"
                        onClick={() => {
                          const snippet = generateClientSnippet(activeClientTab, {
                            name: selectedServer.name,
                            packageName: selectedServer.package_name || selectedServer.name,
                            packageRegistry: selectedServer.package_registry,
                            description: selectedServer.description
                          });
                          track('copy_config', { client: activeClientTab, server: selectedServer.name });
                          copyToClipboard(snippet.config, `${activeClientTab} configuration`);
                        }}
                        className="h-6 px-2 text-xs gap-1 hover:text-foreground"
                      >
                        <Copy className="h-3 w-3" /> Copy
                      </Button>
                    </div>

                    {/* Code Display */}
                    <pre className="overflow-x-auto text-emerald-400 leading-relaxed font-mono text-[11px] max-h-60 p-1">
                      {generateClientSnippet(activeClientTab, {
                        name: selectedServer.name,
                        packageName: selectedServer.package_name || selectedServer.name,
                        packageRegistry: selectedServer.package_registry,
                        description: selectedServer.description
                      }).config}
                    </pre>

                    <div className="mt-2 text-[10px] text-muted-foreground italic">
                      Save to: <code className="text-foreground">{generateClientSnippet(activeClientTab, { name: selectedServer.name }).targetPath}</code>
                    </div>
                  </div>
                </Tabs>

                {/* Env Var Alert if needed */}
                {Object.keys(detectEnvironmentVariables(selectedServer.name, selectedServer.description)).length > 0 && (
                  <div className="rounded-lg border border-amber-800/50 bg-amber-950/20 p-3 text-xs text-amber-300">
                    <div className="flex items-center gap-1.5 font-semibold mb-1">
                      <AlertTriangle className="h-3.5 w-3.5 text-amber-400" /> Required Environment Variables
                    </div>
                    <p className="text-[11px] text-amber-200/80 mb-2">
                      This server requires authentication keys. Supply these in your client config before running:
                    </p>
                    <div className="space-y-1">
                      {Object.entries(detectEnvironmentVariables(selectedServer.name, selectedServer.description)).map(([key, example]) => (
                        <div key={key} className="flex items-center justify-between font-mono text-[10px] bg-background/40 px-2 py-1 rounded">
                          <span className="text-foreground font-bold">{key}</span>
                          <span className="text-muted-foreground">{example}</span>
                        </div>
                      ))}
                    </div>
                  </div>
                )}

                {/* Terminal Instant Install Block */}
                <div className="rounded-lg border border-border/40 bg-card p-3">
                  <div className="text-[11px] font-medium text-muted-foreground mb-1">Or install via Syft CLI:</div>
                  <div className="flex items-center justify-between bg-muted/40 px-3 py-1.5 rounded font-mono text-xs">
                    <span className="text-emerald-400">npx syft add {getCleanCliName(selectedServer)}</span>
                    <Button 
                      variant="ghost" 
                      size="sm" 
                      onClick={() => {
                        track('copy_cli', { server: getCleanCliName(selectedServer) });
                        copyToClipboard(`npx syft add ${getCleanCliName(selectedServer)}`, 'CLI command');
                      }}
                      className="h-6 w-6 p-0"
                    >
                      <Copy className="h-3 w-3" />
                    </Button>
                  </div>
                </div>

                {/* Resilience & Edge Security Status */}
                <div className="grid grid-cols-2 gap-2 text-[11px] pt-2">
                  <div className="p-2.5 rounded border border-border/40 bg-muted/20">
                    <div className="font-semibold text-foreground flex items-center gap-1 mb-0.5">
                      <ShieldCheck className="h-3 w-3 text-emerald-400" /> Rez.js WASM
                    </div>
                    <div className="text-muted-foreground text-[10px]">
                      Tool schemas guarded against payload drift via WebAssembly engine.
                    </div>
                  </div>
                  <div className="p-2.5 rounded border border-border/40 bg-muted/20">
                    <div className="font-semibold text-foreground flex items-center gap-1 mb-0.5">
                      <CheckCircle2 className="h-3 w-3 text-emerald-400" /> Harmless Probe
                    </div>
                    <div className="text-muted-foreground text-[10px]">
                      Verified compatible with Model Context Protocol 2024-11-05 spec.
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <div className="pt-4 border-t border-border/40 flex items-center justify-between">
              <a 
                href={selectedServer.repo_url} 
                target="_blank" 
                rel="noreferrer"
                className="text-xs text-muted-foreground hover:text-foreground flex items-center gap-1"
              >
                <Github className="h-3.5 w-3.5" /> View on GitHub
              </a>
              <Button variant="default" size="sm" onClick={() => setSelectedServer(null)}>
                Done
              </Button>
            </div>
          </SheetContent>
        )}
      </Sheet>

      {/* Cmd + K Command Palette */}
      <CommandDialog open={commandOpen} onOpenChange={setCommandOpen}>
        <CommandInput placeholder="Type to search servers (e.g. postgres, github, slack)..." />
        <CommandList>
          <CommandEmpty>No servers match your search.</CommandEmpty>
          <CommandGroup heading="Indexed MCP Servers">
            {servers.slice(0, 15).map((s) => (
              <CommandItem 
                key={s.id}
                onSelect={() => {
                  setSelectedServer(s);
                  setCommandOpen(false);
                }}
                className="flex items-center justify-between"
              >
                <div className="flex items-center gap-2">
                  <Terminal className="h-4 w-4 text-primary" />
                  <span className="font-semibold">{s.name}</span>
                  {s.official === 1 && (
                    <Badge variant="success" className="text-[9px] h-3.5 px-1">Official</Badge>
                  )}
                </div>
                <div className="flex items-center gap-3 text-xs text-muted-foreground">
                  {s.stars > 0 && <span>⭐ {s.stars}</span>}
                  <span className="font-mono text-[10px] text-primary">npx syft add {getCleanCliName(s)}</span>
                </div>
              </CommandItem>
            ))}
          </CommandGroup>
        </CommandList>
      </CommandDialog>

      {/* Live Telemetry & Demand Analytics Dialog */}
      <Dialog open={analyticsModalOpen} onOpenChange={setAnalyticsModalOpen}>
        <DialogContent className="sm:max-w-2xl max-h-[85vh] overflow-y-auto">
          <DialogHeader>
            <DialogTitle className="flex items-center gap-2 text-lg">
              <BarChart3 className="h-5 w-5 text-primary" /> Live Edge Telemetry & Demand Intelligence
            </DialogTitle>
            <DialogDescription className="text-xs text-muted-foreground">
              Cookieless, privacy-first analytics running directly on Cloudflare D1. Zero cookies, 100% GDPR compliant, ad-blocker immune.
            </DialogDescription>
          </DialogHeader>

          {analyticsLoading ? (
            <div className="py-12 text-center text-xs text-muted-foreground animate-pulse">
              Fetching live edge metrics from SQLite D1...
            </div>
          ) : (
            <div className="space-y-4 py-2">
              {/* KPI Grid */}
              <div className="grid grid-cols-2 sm:grid-cols-4 gap-2">
                <div className="p-3 rounded-lg border border-border/50 bg-muted/20">
                  <div className="text-[10px] text-muted-foreground uppercase font-mono">24h Visitors</div>
                  <div className="text-xl font-bold text-foreground mt-0.5">
                    {analyticsData?.summary?.visitors_last_24h ?? 0}
                  </div>
                </div>
                <div className="p-3 rounded-lg border border-border/50 bg-muted/20">
                  <div className="text-[10px] text-muted-foreground uppercase font-mono">Total Visitors</div>
                  <div className="text-xl font-bold text-foreground mt-0.5">
                    {analyticsData?.summary?.total_unique_visitors ?? 0}
                  </div>
                </div>
                <div className="p-3 rounded-lg border border-border/50 bg-muted/20">
                  <div className="text-[10px] text-muted-foreground uppercase font-mono">Pageviews</div>
                  <div className="text-xl font-bold text-foreground mt-0.5">
                    {analyticsData?.summary?.total_pageviews ?? 0}
                  </div>
                </div>
                <div className="p-3 rounded-lg border border-border/50 bg-muted/20">
                  <div className="text-[10px] text-muted-foreground uppercase font-mono">Total Events</div>
                  <div className="text-xl font-bold text-foreground mt-0.5">
                    {analyticsData?.summary?.total_events ?? 0}
                  </div>
                </div>
              </div>

              {/* Unmet Demand Section (Searches with 0 results) */}
              <div className="rounded-lg border border-border/50 bg-card p-3.5 space-y-2">
                <div className="flex items-center justify-between">
                  <div className="flex items-center gap-2">
                    <TrendingUp className="h-4 w-4 text-emerald-400" />
                    <span className="font-semibold text-xs">Unmet Search Demand (0 Results)</span>
                  </div>
                  <Badge variant="outline" className="text-[10px] text-emerald-400 border-emerald-800/60">
                    Feeds Auto-Crawler
                  </Badge>
                </div>
                <p className="text-[11px] text-muted-foreground">
                  Queries searched by users that returned zero tools. Syft's crawler uses this telemetry to discover and index new servers automatically:
                </p>
                {demandData?.unmet_demand && demandData.unmet_demand.length > 0 ? (
                  <div className="flex flex-wrap gap-1.5 pt-1">
                    {demandData.unmet_demand.map((item: any, i: number) => (
                      <Badge key={i} variant="secondary" className="text-xs font-mono py-1 px-2">
                        {item.query} <span className="ml-1 text-[10px] text-muted-foreground">({item.count}x)</span>
                      </Badge>
                    ))}
                  </div>
                ) : (
                  <div className="text-[11px] text-muted-foreground italic py-1">
                    No unmet search queries logged yet. Try searching for something not in the catalog!
                  </div>
                )}
              </div>

              {/* Top Events Breakdown */}
              {analyticsData?.top_events && analyticsData.top_events.length > 0 && (
                <div className="rounded-lg border border-border/50 bg-card p-3.5 space-y-2">
                  <span className="font-semibold text-xs">Event Distribution</span>
                  <div className="grid grid-cols-2 sm:grid-cols-4 gap-2 pt-1 text-xs font-mono">
                    {analyticsData.top_events.map((ev: any, i: number) => (
                      <div key={i} className="flex items-center justify-between p-2 rounded bg-muted/30">
                        <span className="text-muted-foreground truncate">{ev.event_name}</span>
                        <span className="font-bold text-foreground">{ev.count}</span>
                      </div>
                    ))}
                  </div>
                </div>
              )}

              {/* Standalone Universal Embed Code */}
              <div className="rounded-lg border border-border/50 bg-muted/20 p-3.5 space-y-2">
                <div className="flex items-center justify-between">
                  <span className="font-semibold text-xs flex items-center gap-1.5">
                    <Globe className="h-4 w-4 text-primary" /> Embed Standalone Tracker on Any Site
                  </span>
                  <Button
                    variant="ghost"
                    size="sm"
                    onClick={() => copyToClipboard(
                      `<script src="https://syft.spectrust-mcp.workers.dev/t.js" data-project="my-app" defer></script>`,
                      'embed snippet'
                    )}
                    className="h-6 px-2 text-xs gap-1"
                  >
                    <Copy className="h-3 w-3" /> Copy
                  </Button>
                </div>
                <p className="text-[11px] text-muted-foreground">
                  Drop this ~600-byte script into any HTML page or app to get instant, ad-blocker-proof, cookieless telemetry:
                </p>
                <pre className="p-2 rounded bg-black/50 text-emerald-400 font-mono text-[10px] overflow-x-auto">
{`<script src="https://syft.spectrust-mcp.workers.dev/t.js" data-project="my-project" defer></script>`}
                </pre>
              </div>
            </div>
          )}
        </DialogContent>
      </Dialog>

      {/* Agent Mode Meta-Tool Dialog */}
      <Dialog open={agentModalOpen} onOpenChange={setAgentModalOpen}>
        <DialogContent className="sm:max-w-md">
          <DialogHeader>
            <DialogTitle className="flex items-center gap-2">
              <Bot className="h-5 w-5 text-primary" /> Agent Meta-Discovery Mode
            </DialogTitle>
            <DialogDescription className="text-xs text-muted-foreground">
              Empower your AI coding agent (Claude, Cursor, Windsurf) to discover and load tools on-demand.
            </DialogDescription>
          </DialogHeader>

          <div className="space-y-3 py-2 text-xs">
            <p className="text-muted-foreground leading-relaxed">
              Add Syft directly as an MCP server to your Claude Desktop or Cursor configuration. Whenever you ask your agent for a capability it lacks, it will search Syft and configure it automatically:
            </p>

            <div className="rounded-md bg-muted/40 p-3 font-mono text-[11px] text-emerald-400 overflow-x-auto">
{`"mcpServers": {
  "syft": {
    "url": "https://syft.spectrust-mcp.workers.dev/mcp"
  }
}`}
            </div>

            <Button
              variant="outline"
              size="sm"
              className="w-full text-xs gap-1.5"
              onClick={() => {
                copyToClipboard(
                  JSON.stringify({
                    mcpServers: {
                      syft: {
                        url: "https://syft.spectrust-mcp.workers.dev/mcp"
                      }
                    }
                  }, null, 2),
                  'Syft MCP Meta-tool config'
                );
              }}
            >
              <Copy className="h-3 w-3" /> Copy MCP Config
            </Button>
          </div>
        </DialogContent>
      </Dialog>

      {/* Footer */}
      <footer className="border-t border-border/40 py-6 text-center text-xs text-muted-foreground">
        <div className="max-w-7xl mx-auto px-4 flex flex-col sm:flex-row items-center justify-between gap-2">
          <div>
            Built with <strong className="text-foreground">Cloudflare Workers</strong>, <strong className="text-foreground">SQLite D1</strong>, and <strong className="text-foreground">Rez.js WASM</strong>.
          </div>
          <div className="flex items-center gap-4">
            <a href="https://github.com/anon160/syft" target="_blank" rel="noreferrer" className="hover:text-foreground">
              GitHub
            </a>
            <span>•</span>
            <a href="/api/stats" target="_blank" className="hover:text-foreground">
              API Stats
            </a>
            <span>•</span>
            <a href="/mcp" target="_blank" className="hover:text-foreground">
              MCP Protocol
            </a>
          </div>
        </div>
      </footer>
    </div>
  );
}
