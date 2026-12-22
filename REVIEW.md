# Review guide

## Passes
1. **Correctness:** bugs, broken edge cases, corrupt or missing stored data.
2. **Security and privacy:** unsafe DOM writes, external requests, new dependencies.
3. **Spec conformance:** every requirement in `spec.md` is met and tested; nothing extra.

## Severity
- **Important:** would break behaviour, lose data or expose the user. Fix before merge.
- **Nit:** report at most three. Style that Prettier or ESLint handles is not reported.
