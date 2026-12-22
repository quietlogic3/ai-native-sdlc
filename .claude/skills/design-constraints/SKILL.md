---
name: design-constraints
description: UX, accessibility, security and privacy decisions for this site. Use when writing or reviewing a spec, plan or UI change.
user-invocable: false
---
## UX and accessibility
- Every action works with the keyboard alone, and focus stays somewhere sensible after it.
- Every control has a visible label or an accessible name.
- Usable at 360px wide. Follow the system light/dark preference.
- Empty states say what to do next.

## Security and privacy
- No analytics, third-party scripts, fonts or other external requests.
- Stored data is untrusted input: validate it on load and survive corrupt values.
- A new runtime dependency needs a reason written in the spec.

If a request conflicts with one of these, list it under "Concerns" in the spec for the owner to decide. Don't settle it yourself.
