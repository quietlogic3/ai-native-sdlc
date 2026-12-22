// @vitest-environment node
// One contract for every agent adapter: the same cases must block or pass in each tool's format.
import { execFileSync, spawnSync } from 'node:child_process';
import { mkdirSync, mkdtempSync, realpathSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join, resolve } from 'node:path';
import { afterAll, beforeAll, describe, expect, test } from 'vitest';

const env = Object.fromEntries(Object.entries(process.env).filter(([k]) => !k.startsWith('GIT_')));
const run = (script: string, args: string[], input = '', cwd = process.cwd()) =>
  spawnSync(resolve(script), args, { input, cwd, env, encoding: 'utf8' });

let repo: string;
const git = (...args: string[]) => execFileSync('git', args, { cwd: repo, env, stdio: 'pipe' });

beforeAll(() => {
  repo = realpathSync(mkdtempSync(join(tmpdir(), 'sdlc-')));
  git('init', '-q', '-b', 'fix/bug');
  git('config', 'user.email', 'test@example.com');
  git('config', 'user.name', 'test');
  mkdirSync(join(repo, 'tests'));
  writeFileSync(join(repo, 'tests/old.test.ts'), 'a\n');
  git('add', '.');
  git('commit', '-qm', 'init');
});
afterAll(() => rmSync(repo, { recursive: true, force: true }));

type Result = ReturnType<typeof run>;
const exitBlocks = (r: Result) => r.status === 2;
const jsonBlocks = (r: Result) => JSON.parse(r.stdout).decision === 'deny';

const adapters = [
  {
    name: 'claude',
    script: '.claude/adapter.sh',
    command: (command: string) => ({ tool_input: { command } }),
    edit: (file: string) => ({ tool_input: { file_path: file } }),
    blocked: exitBlocks,
  },
  {
    name: 'codex',
    script: '.codex/adapter.sh',
    command: (command: string) => ({ tool_input: { command } }),
    edit: (file: string) => ({
      cwd: repo,
      tool_input: { command: `*** Begin Patch\n*** Update File: ${file}\n*** End Patch` },
    }),
    blocked: exitBlocks,
  },
  {
    name: 'antigravity',
    script: '.agents/adapter.sh',
    command: (command: string) => ({ toolCall: { args: { CommandLine: command } } }),
    edit: (file: string) => ({ toolCall: { args: { Path: file } } }),
    blocked: jsonBlocks,
  },
];

const gated = [
  'git push origin main',
  'git push origin HEAD:main',
  'gh pr merge 1 --squash',
  'gh workflow run deploy.yml',
  'gh api repos/o/r/actions/runs/1/pending_deployments -X POST',
];
const allowed = ['npm test', 'gh workflow run health.yml', 'git log main..HEAD'];

describe.each(adapters)('$name adapter', ({ script, command, edit, blocked }) => {
  const gate = (cmd: string) => run(script, ['gate'], JSON.stringify(command(cmd)));
  const lock = (file: string) => run(script, ['test-lock'], JSON.stringify(edit(file)));

  test.each(gated)('blocks: %s', (cmd) => expect(blocked(gate(cmd))).toBe(true));
  test.each(allowed)('allows: %s', (cmd) => expect(blocked(gate(cmd))).toBe(false));
  test('blocks when the input cannot be read', () => {
    expect(blocked(run(script, ['gate'], 'not json'))).toBe(true);
  });
  test('locks committed tests on fix/*', () => {
    expect(blocked(lock(join(repo, 'tests/old.test.ts')))).toBe(true);
    expect(blocked(lock(join(repo, 'tests/new.test.ts')))).toBe(false);
  });
});

describe('git hooks', () => {
  const push = (ref: string) => run('.githooks/pre-push', [], `x 1 ${ref} 2\n`);

  test('refuse a push to main only', () => {
    expect(push('refs/heads/main').status).toBe(1);
    expect(push('refs/heads/feat/x').status).toBe(0);
  });
  test('refuse a changed test on fix/*, allow a new one', () => {
    writeFileSync(join(repo, 'tests/new.test.ts'), 'b\n');
    git('add', '.');
    expect(run('.githooks/pre-commit', [], '', repo).status).toBe(0);
    writeFileSync(join(repo, 'tests/old.test.ts'), 'changed\n');
    git('add', '.');
    expect(run('.githooks/pre-commit', [], '', repo).status).toBe(2);
  });
});
