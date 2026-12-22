---
paths:
  - "src/**"
  - "index.html"
---
- Render user-entered text with `textContent`, never `innerHTML`.
- Keep state and storage logic free of DOM access so it can be unit tested.
