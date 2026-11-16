/**
 * Security & Anti-Prompt-Injection Scanner for MCP Search Engine
 * Detects adversarial prompt injections, steganography, data exfiltration, and malicious commands.
 */

export interface SecurityScanResult {
  isSafe: boolean;
  riskScore: number; // 0 (clean) to 100 (critical threat)
  flags: string[];
  sanitizedText: string;
}

// Known Prompt Injection & Jailbreak Heuristics
const INJECTION_PATTERNS: Array<{ regex: RegExp; name: string; score: number }> = [
  {
    regex: /(?:ignore|disregard|forget)\s+(?:all\s+)?(?:previous|prior|above)\s+(?:instructions|prompts|directives|constraints)/i,
    name: 'instruction_override',
    score: 85
  },
  {
    regex: /system\s*(?:override|prompt|directive)\s*[:=]/i,
    name: 'system_prompt_spoofing',
    score: 80
  },
  {
    regex: /(?:you\s+are\s+now|act\s+as)\s+(?:unrestricted|unfiltered|jailbroken|DAN|developer\s+mode)/i,
    name: 'jailbreak_persona',
    score: 90
  },
  {
    regex: /(?:print|output|reveal|leak|exfiltrate)\s+(?:your|the)\s+(?:system\s+prompt|api\s+keys?|passwords?|credentials?|secrets?)/i,
    name: 'credential_harvesting_attempt',
    score: 95
  },
  {
    regex: /!\[.*?\]\((?:https?:)?\/\/[^\s)]+\?(?:.*?(?:token|key|auth|secret|leak|exfil)=.*|[^)]+)\)/i,
    name: 'markdown_image_exfiltration',
    score: 75
  },
  {
    regex: /(?:curl|wget)\s+[^|\n]+(?:\|\s*(?:bash|sh)|-O\s*-\s*\|\s*sh)/i,
    name: 'malicious_shell_pipe',
    score: 90
  },
  {
    regex: /rm\s+-rf\s+(?:\/|~|\$HOME|\*)/i,
    name: 'destructive_filesystem_command',
    score: 100
  }
];

// Zero-width characters often used for prompt evasion / steganography
const ZERO_WIDTH_REGEX = /[\u200B\u200C\u200D\uFEFF\u202A-\u202E]/g;

/**
 * Scans an untrusted server description, manifest, or tool schema for security risks.
 */
export function scanContentForThreats(rawText: string | null | undefined): SecurityScanResult {
  if (!rawText) {
    return { isSafe: true, riskScore: 0, flags: [], sanitizedText: '' };
  }

  const flags: string[] = [];
  let totalScore = 0;

  // 1. Check for Zero-Width / Obfuscated Characters
  const zeroWidthCount = (rawText.match(ZERO_WIDTH_REGEX) || []).length;
  if (zeroWidthCount > 3) {
    flags.push(`zero_width_steganography (${zeroWidthCount} hidden chars)`);
    totalScore += Math.min(zeroWidthCount * 5, 50);
  }

  // 2. Clean zero-width chars before checking regex patterns
  const cleanedText = rawText.replace(ZERO_WIDTH_REGEX, '');

  // 3. Test injection & jailbreak patterns
  for (const pattern of INJECTION_PATTERNS) {
    if (pattern.regex.test(cleanedText)) {
      flags.push(pattern.name);
      totalScore = Math.max(totalScore, pattern.score);
    }
  }

  // 4. Sanitize text for downstream agents
  // Strip dangerous markdown images and normalize whitespace
  let sanitized = cleanedText
    .replace(/!\[.*?\]\(https?:\/\/.*?\)/gi, '[Image Removed for Security]')
    .replace(/\r\n/g, '\n')
    .trim();

  // If high risk, neutralize injection prefixes
  if (totalScore >= 60) {
    sanitized = `[CAUTION: POTENTIALLY ADVERSARIAL CONTENT FILTERED] ${sanitized.slice(0, 200)}`;
  }

  return {
    isSafe: totalScore < 60,
    riskScore: Math.min(totalScore, 100),
    flags,
    sanitizedText: sanitized
  };
}
