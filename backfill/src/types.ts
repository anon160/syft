export interface ExtractedTool {
  name: string;
  description: string;
  tokenCost: number;
}

export interface DiscoveredServer {
  canonicalKey: string;
  name: string;
  description: string;
  repoUrl: string;
  homepageUrl?: string;
  packageRegistry: 'npm' | 'pypi' | 'docker' | 'none';
  packageName?: string;
  installCommand?: string;
  clientConfig?: string;
  transport: 'stdio' | 'sse' | 'streamable_http';
  remoteUrl?: string;
  stars: number;
  forks: number;
  openIssues: number;
  lastPushedAt?: string;
  tokenCostEstimate: number;
  official: boolean;
  tools: ExtractedTool[];
}
