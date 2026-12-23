#!/usr/bin/env node
/**
 * Local Security Guard for Google Antigravity
 * 100% local, zero-account, zero-dependency secret & command safety hook.
 *
 * Events handled:
 *   - PreInvocation (invocationNum === 0): blocks prompts containing real secrets
 *     BEFORE they reach the LLM.
 *   - PreToolUse (write_file | edit_file): blocks writing hardcoded secrets into code.
 *   - PreToolUse (run_command): blocks pipe-to-shell remote execution & credential
 *     exfiltration; asks confirmation for dangerous git actions (force push main, git add -f .env).
 */

import { readFileSync } from 'node:fs';
import { pathToFileURL } from 'node:url';

export const SECRET_PATTERNS = [
  { name: 'AWS Access Key ID', re: /\bAKIA[0-9A-Z]{16}\b/ },
  { name: 'AWS Secret Access Key', re: /aws_secret_access_key\s*[=:]\s*['"]?[A-Za-z0-9/+=]{40}['"]?/i },
  { name: 'GCP API Key', re: /\bAIza[0-9A-Za-z_-]{35}\b/ },
  { name: 'Azure Storage Connection String', re: /DefaultEndpointsProtocol=https;AccountName=[^;\s]+;AccountKey=[A-Za-z0-9+/=]{40,}/i },
  { name: 'GitHub Token', re: /\b(?:ghp|gho|ghu|ghs|ghr)_[A-Za-z0-9_]{36}\b/ },
  { name: 'GitHub Fine-Grained PAT', re: /\bgithub_pat_[A-Za-z0-9_]{22,255}\b/ },
  { name: 'GitLab PAT', re: /\bglpat-[A-Za-z0-9_-]{20,}\b/ },
  { name: 'Slack Token', re: /\bxox[baprs]-[0-9]{10,13}-[0-9A-Za-z-]{10,}\b/ },
  { name: 'Stripe Live Key', re: /\b(?:sk|rk)_live_[0-9a-zA-Z]{24,}\b/ },
  { name: 'OpenAI API Key', re: /\bsk-(?:proj-[A-Za-z0-9_-]{40,}|[A-Za-z0-9]{20}T3BlbkFJ[A-Za-z0-9]{20})\b/ },
  { name: 'Anthropic API Key', re: /\bsk-ant-[A-Za-z0-9_-]{40,}\b/ },
  { name: 'SendGrid API Key', re: /\bSG\.[A-Za-z0-9_-]{22}\.[A-Za-z0-9_-]{43}\b/ },
  { name: 'Shopify Admin Token', re: /\bshpat_[a-fA-F0-9]{32}\b/ },
  { name: 'npm Access Token', re: /\bnpm_[A-Za-z0-9]{36}\b/ },
  { name: 'PyPI API Token', re: /\bpypi-[A-Za-z0-9_-]{50,}\b/ },
  { name: 'Private Key Block', re: /-----BEGIN (?:RSA |EC |DSA |OPENSSH |PGP )?PRIVATE KEY(?: BLOCK)?-----/ },
  { name: 'Database URI with Credentials', re: /\b(?:postgres(?:ql)?|mysql|mongodb(?:\+srv)?|redis|mssql):\/\/[^\s'"<>@:]+:[^\s'"<>@]{6,}@[^\s'"<>]+/i },
  { name: 'Supabase Service Role / JWT', re: /\beyJ[A-Za-z0-9_-]{20,}\.eyJ[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{20,}\b/ },
  { name: 'Discord Webhook', re: /https:\/\/discord(?:app)?\.com\/api\/webhooks\/[0-9]+\/[A-Za-z0-9_-]{20,}/ },
  { name: 'Slack Webhook', re: /https:\/\/hooks\.slack\.com\/services\/T[A-Z0-9]{8,}\/B[A-Z0-9]{8,}\/[A-Za-z0-9]{20,}/ },
];

const PLACEHOLDER_TOKENS = [
  'replace_with',
  'your_',
  'your-',
  'placeholder',
  'example_',
  'example-',
  'example.com',
  'example.org',
  'changeme',
  'dummy_',
  'dummy-',
  'fake_',
  'fake-',
  'sk_test_',
  'pk_test_',
  'xxxxxxxx',
  '<your',
  '{{',
  '${',
];

const SKIP_WRITE_PATH_RE = /(?:^|[\\/])(?:\.env\.(?:example|sample|template)|secrets-patterns\.md|security-checklist\.md|guard\.test\.mjs|guard\.mjs|scan_secrets\.py)$/i;

const DANGEROUS_CMD_DENY = [
  {
    name: 'Pipe-to-shell remote execution',
    re: /(?:curl|wget)\s+[^\n|]*\|\s*(?:sudo\s+)?(?:ba|z|da)?sh\b/i,
  },
  {
    name: 'PowerShell remote Invoke-Expression (irm | iex)',
    re: /(?:iex|Invoke-Expression)\s*\(\s*(?:irm|Invoke-RestMethod|iwr|Invoke-WebRequest)\b|(?:irm|Invoke-RestMethod|iwr|Invoke-WebRequest)\s+[^\n|]*\|\s*(?:iex|Invoke-Expression)\b/i,
  },
  {
    name: 'Credential exfiltration attempt',
    re: /(?:curl|wget|Invoke-WebRequest|Invoke-RestMethod)\b[^\n]*(?:~\/\.ssh|id_rsa|id_ed25519|oauth_creds\.json|antigravity-oauth-token|\.aws\/credentials)/i,
  },
];

const DANGEROUS_CMD_ASK = [
  {
    name: 'Force-staging .env file',
    re: /\bgit\s+add\b[^\n]*(?:-f|--force)\b[^\n]*\.env\b/i,
  },
  {
    name: 'Force-pushing to main/master branch',
    re: /\bgit\s+push\b[^\n]*(?:--force(?:-with-lease)?|\s-f\b)[^\n]*\b(?:main|master)\b/i,
  },
];

function isPlaceholderLine(line) {
  const lower = line.toLowerCase();
  return PLACEHOLDER_TOKENS.some((t) => lower.includes(t));
}

export function scanTextForSecrets(text) {
  if (!text || typeof text !== 'string') return [];
  const found = new Set();
  const lines = text.split(/\r?\n/);

  for (const line of lines) {
    if (!line || line.length > 4000) continue;
    if (isPlaceholderLine(line)) continue;
    for (const { name, re } of SECRET_PATTERNS) {
      if (re.test(line)) {
        found.add(name);
      }
    }
  }
  return [...found];
}

export function evaluateHookPayload(payload) {
  if (!payload || typeof payload !== 'object') return {};

  const event = payload.hookEventName;

  // 1. PreInvocation: scan user prompt on first model invocation of each turn
  if (event === 'PreInvocation') {
    if (payload.invocationNum !== 0) {
      return {};
    }
    const matches = scanTextForSecrets(payload.lastUserInput || '');
    if (matches.length > 0) {
      return {
        injectSteps: [
          {
            errorMessage: {
              userMessage:
                `[local-security-guard] Posible secreto detectado en tu prompt (${matches.join(', ')}). ` +
                'La solicitud se bloqueó localmente antes de enviarse al modelo. ' +
                'Si era una credencial real, rótala de inmediato en su proveedor y usa variables de entorno (.env).',
            },
          },
        ],
        terminationBehavior: 'terminate',
      };
    }
    return {};
  }

  // 2. PreToolUse: guard file writes/edits and risky shell commands
  if (event === 'PreToolUse') {
    const toolName = payload.toolCall?.name || '';
    const args = payload.toolCall?.args || {};

    if (toolName === 'write_file' || toolName === 'edit_file') {
      const targetPath = String(args.Path || '');
      if (SKIP_WRITE_PATH_RE.test(targetPath)) {
        return { decision: 'allow' };
      }

      const chunks = [];
      if (typeof args.Content === 'string') chunks.push(args.Content);
      if (typeof args.Replacement === 'string') chunks.push(args.Replacement);
      if (Array.isArray(args.Edits)) {
        for (const edit of args.Edits) {
          if (edit && typeof edit.Replacement === 'string') {
            chunks.push(edit.Replacement);
          }
        }
      }

      const matches = scanTextForSecrets(chunks.join('\n'));
      if (matches.length > 0) {
        return {
          decision: 'deny',
          reason:
            `[local-security-guard] Escritura bloqueada en "${targetPath}": se detectó un posible secreto hardcodeado (${matches.join(', ')}). ` +
            'Mueve las credenciales a variables de entorno o a un archivo .env excluido en .gitignore.',
        };
      }
      return { decision: 'allow' };
    }

    if (toolName === 'run_command') {
      const cmd = String(args.CommandLine || '');
      for (const rule of DANGEROUS_CMD_DENY) {
        if (rule.re.test(cmd)) {
          return {
            decision: 'deny',
            reason: `[local-security-guard] Comando bloqueado por seguridad (${rule.name}). Inspecciona el script en cuarentena antes de ejecutarlo.`,
          };
        }
      }
      for (const rule of DANGEROUS_CMD_ASK) {
        if (rule.re.test(cmd)) {
          return {
            decision: 'ask',
            reason: `[local-security-guard] Confirmación requerida: ${rule.name}.`,
          };
        }
      }
      return { decision: 'allow' };
    }

    return { decision: 'allow' };
  }

  return {};
}

function main() {
  let raw = '';
  try {
    raw = readFileSync(0, 'utf8');
  } catch {
    process.stdout.write('{}\n');
    return;
  }

  if (!raw.trim()) {
    process.stdout.write('{}\n');
    return;
  }

  let payload;
  try {
    payload = JSON.parse(raw);
  } catch {
    process.stdout.write('{}\n');
    return;
  }

  const result = evaluateHookPayload(payload);
  process.stdout.write(`${JSON.stringify(result)}\n`);
}

if (import.meta.url === pathToFileURL(process.argv[1] || '').href) {
  main();
}
