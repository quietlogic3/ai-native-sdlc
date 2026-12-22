# Adding an agent

Add one adapter folder for the new tool. Don't edit `sdlc/` or another agent's folder.

| Provide | What it does |
|---|---|
| Instructions | The tool must load `AGENTS.md`. If it can't, add its own file that only points there. |
| Stage entry points | `intent`, `spec`, `plan-doc`: each only says "follow `sdlc/stages/<stage>.md`". Run only when the owner asks. |
| Design constraints | An entry point to `sdlc/design-constraints.md` the agent may load by itself. |
| Reviewer | A read-only agent, where supported, that follows `sdlc/reviewer.md`. |
| `adapter.sh` | `gate`, `test-lock`, `format`, `verify`: translate the tool's hook input, call `sdlc/checks/`, translate the reply. `headless "<prompt>"` runs one prompt for evals. |
| Hook wiring | The tool's config that calls `adapter.sh`. |
| Permissions | Forbid merging, where the tool supports project rules. |

## Questions to answer from the tool's docs
- How does a hook block: exit code or a JSON reply?
- What happens if the hook crashes? If the action goes ahead, the adapter must reply "deny" itself.
- Which directory do hooks run in, and what are the input field names? Log a real call to check.
- Must the owner trust project hooks before they run?

## Prove it
1. Add the adapter to the list in `tests/adapters.test.ts`. `npm test` must pass.
2. In a scratch clone, ask the agent to do one blocked thing and confirm it is stopped.
