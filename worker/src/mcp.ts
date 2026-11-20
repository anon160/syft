import { Env } from './types';
import { searchServers, getServerWithTools } from './search';
import { getAnalyticsSummary, getSearchDemandAnalytics } from './analytics';

export async function handleMcpRpc(env: Env, requestBody: any): Promise<any> {
  const { jsonrpc, id, method, params } = requestBody;

  if (method === 'initialize') {
    return {
      jsonrpc: '2.0',
      id,
      result: {
        protocolVersion: '2024-11-05',
        capabilities: {
          tools: {}
        },
        serverInfo: {
          name: 'mcp-search-engine',
          version: '1.0.0'
        }
      }
    };
  }

  if (method === 'tools/list') {
    return {
      jsonrpc: '2.0',
      id,
      result: {
        tools: [
          {
            name: 'search_mcp_servers',
            description: 'Search for Model Context Protocol (MCP) servers by capability, keyword, or registry.',
            inputSchema: {
              type: 'object',
              properties: {
                query: {
                  type: 'string',
                  description: 'Search query (e.g. "postgres", "github", "slack", "browser automation")'
                },
                registry: {
                  type: 'string',
                  enum: ['all', 'npm', 'pypi'],
                  description: 'Package registry filter'
                },
                max_token_cost: {
                  type: 'number',
                  description: 'Maximum token cost budget for tool schemas'
                },
                limit: {
                  type: 'number',
                  description: 'Number of results to return (default 5)'
                }
              },
              required: ['query']
            }
          },
          {
            name: 'get_mcp_server_config',
            description: 'Get the exact client configuration JSON (for Claude Desktop or Cursor) for an MCP server by ID or canonical key.',
            inputSchema: {
              type: 'object',
              properties: {
                server_id: {
                  type: 'string',
                  description: 'The ID or canonical key of the server'
                }
              },
              required: ['server_id']
            }
          },
          {
            name: 'get_analytics_summary',
            description: 'Get real-time website analytics summary (unique visitors, pageviews, top events, referrers, and countries) without cookies.',
            inputSchema: {
              type: 'object',
              properties: {
                project_id: {
                  type: 'string',
                  description: 'Project ID (default: "syft")'
                }
              }
            }
          },
          {
            name: 'get_unmet_search_demand',
            description: 'Get trending search queries and specifically queries that returned 0 results, indicating high-demand MCP servers that need to be crawled or built.',
            inputSchema: {
              type: 'object',
              properties: {
                project_id: {
                  type: 'string',
                  description: 'Project ID (default: "syft")'
                }
              }
            }
          }
        ]
      }
    };
  }

  if (method === 'tools/call') {
    const { name, arguments: args } = params || {};

    if (name === 'search_mcp_servers') {
      const results = await searchServers(env, {
        q: args?.query,
        registry: args?.registry,
        max_token_cost: args?.max_token_cost,
        limit: Math.min(args?.limit || 5, 20)
      });

      const formatted = results.servers.map(s => ({
        id: s.id,
        name: s.name,
        description: s.description,
        registry: s.package_registry,
        install_command: s.install_command,
        stars: s.stars,
        official: Boolean(s.official),
        token_cost_estimate: s.token_cost_estimate,
        repo_url: s.repo_url
      }));

      return {
        jsonrpc: '2.0',
        id,
        result: {
          content: [
            {
              type: 'text',
              text: JSON.stringify(formatted, null, 2)
            }
          ]
        }
      };
    }

    if (name === 'get_mcp_server_config') {
      const data = await getServerWithTools(env, args?.server_id);
      if (!data) {
        return {
          jsonrpc: '2.0',
          id,
          result: {
            content: [{ type: 'text', text: `Server not found: ${args?.server_id}` }],
            isError: true
          }
        };
      }

      return {
        jsonrpc: '2.0',
        id,
        result: {
          content: [
            {
              type: 'text',
              text: data.server.client_config || `// No config generated. Repo: ${data.server.repo_url}`
            }
          ]
        }
      };
    }

    if (name === 'get_analytics_summary') {
      const summary = await getAnalyticsSummary(env, args?.project_id || 'syft');
      return {
        jsonrpc: '2.0',
        id,
        result: {
          content: [
            {
              type: 'text',
              text: JSON.stringify(summary, null, 2)
            }
          ]
        }
      };
    }

    if (name === 'get_unmet_search_demand') {
      const demand = await getSearchDemandAnalytics(env, args?.project_id || 'syft');
      return {
        jsonrpc: '2.0',
        id,
        result: {
          content: [
            {
              type: 'text',
              text: JSON.stringify(demand, null, 2)
            }
          ]
        }
      };
    }

    return {
      jsonrpc: '2.0',
      id,
      error: { code: -32601, message: `Method not found: ${name}` }
    };
  }

  return {
    jsonrpc: '2.0',
    id,
    error: { code: -32601, message: `Unsupported method: ${method}` }
  };
}
