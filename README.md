# AI-native SDLC: static todos app

A small static site used to learn the agentic workflow from
[The AI-Native SDLC Playbook](https://claude.com/resources/articles/the-ai-native-sdlc-playbook).

## What is shared and what is per agent

```
AGENTS.md  REVIEW.md  docs/  sdlc/    shared: instructions, procedures, templates, checks
.githooks/  .github/                  shared: enforcement that applies to any agent
.claude/  CLAUDE.md                   Claude Code
.codex/                               Codex
.agents/                              Antigravity (Codex reads .agents/skills too)
```

A rule that must hold lives in git or GitHub. Agent hooks only give an earlier warning.

## Using an agent

| | Claude Code | Codex | Antigravity |
|---|---|---|---|
| Start a stage | `/intent` | `$intent` | `/intent` |
| Before first use | accept folder trust | trust the project, then `/hooks` to trust the hooks | trust the workspace |
| Blocks reading `.env` | project deny rule | not set up | add `read_file(.env)` to your own settings |
| Blocks merging | project deny rule and gate | project rules and gate | gate; optionally `command(gh pr merge)` in your own settings |
| Reviewer is read-only | yes | no, instruction only | yes, limited tool list |
| Tested | unit cases; see the pull request | **unit cases only, never run in Codex** | unit cases and a live run |

Antigravity's own settings are in `~/.gemini/antigravity-cli/settings.json`.

To add another agent, follow `sdlc/new-agent.md`.

## After cloning
`npm ci` (also turns on the git hooks), then `npx playwright install chromium`.
