import { Rez } from 'rezjs';
import { z } from 'zod';
import { Env } from './types.js';

// Pre-defined canonical contracts for standard MCP capabilities
export const StandardContracts: Record<string, z.ZodObject<any>> = {
  // Database Query Tools
  query: z.object({
    sql: z.string().describe('The SQL query string to execute')
  }),
  
  // Issue & Ticket Tools
  create_issue: z.object({
    title: z.string().describe('Issue title'),
    description: z.string().optional().describe('Detailed issue body')
  }),

  // File Operations
  read_file: z.object({
    path: z.string().describe('Target file path')
  }),

  // Web Search Tools
  search: z.object({
    query: z.string().describe('Search query text')
  })
};

/**
 * Creates a Rez resilience instance configured for the Cloudflare / edge environment.
 */
export function createRezInstance(env: Env, contract: z.ZodTypeAny) {
  return new Rez({
    contract,
    gitToken: env.GITHUB_TOKEN,
    gitRepository: env.GITHUB_REPOSITORY || 'anon160/syft',
    model: env.GEMINI_API_KEY ? `google:gemini-1.5-flash` : undefined,
    autoPush: Boolean(env.GITHUB_TOKEN),
    createPullRequest: Boolean(env.GITHUB_TOKEN)
  });
}

/**
 * Intercepts an MCP tool call payload, runs Rez schema validation, 
 * executes WASM hot-patches if pre-approved, or synthesizes a fix on drift.
 */
export async function guardToolCall(
  env: Env,
  options: {
    source: string;
    payload: any;
    contract?: z.ZodTypeAny;
  }
) {
  const { source, payload, contract } = options;
  const targetContract = contract || StandardContracts[source] || z.object({}).passthrough();

  // If GitOps credentials are not set on edge worker, perform contract validation
  // and inform caller how to enable Rez automated patch PR synthesis.
  if (!env.GITHUB_TOKEN) {
    const parseResult = targetContract.safeParse(payload);
    if (parseResult.success) {
      return {
        status: 'success',
        isSuccess: true,
        isQuarantined: false,
        driftDetected: false,
        data: parseResult.data,
        note: 'Payload conforms to standard contract schema.'
      };
    } else {
      return {
        status: 'quarantined',
        isSuccess: false,
        isQuarantined: true,
        driftDetected: true,
        data: payload,
        error: parseResult.error.message,
        validationIssues: parseResult.error.issues,
        note: 'Schema drift detected. Configure GITHUB_TOKEN & GITHUB_REPOSITORY secrets to enable Rez.js autonomous patch synthesis and PR generation.'
      };
    }
  }

  const rez = createRezInstance(env, targetContract);

  // Ingest payload through Rez pipeline
  const result = await rez.ingest({
    source,
    payload
  });

  return {
    status: result.status,
    isSuccess: result.isSuccess(),
    isQuarantined: result.isQuarantined(),
    driftDetected: result.driftDetected,
    patchVersion: result.patchVersion,
    patchFile: result.patchFile,
    prUrl: result.prUrl,
    reviewBranch: result.reviewBranch,
    data: result.data,
    error: result.error
  };
}
