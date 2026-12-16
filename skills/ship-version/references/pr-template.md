# Pull Request Template

Use this format when the student wants a PR body for Version `<N>`. Skip filler prose and pick the smallest visual that makes the change clear.

```markdown
## Summary

<!-- Pick ONE minimal visual from the menu below:
  - Shallow file tree (new/changed modules)
  - Call tree or component tree
  - Mermaid sequence diagram (primary flow)
  - Small diff sketch (key control-flow change)
-->

```text
<minimal visual summary of Version N>
```

## Evidence

- **Before:** `<previous state, baseline check, or missing capability>`
  **After:** `<lint/typecheck/build exit 0 + verified Version N demo output/screenshot>`

## Merge Danger

**Door:** <two-way | one-way> — <why rollback is trivial or requires migration/cleanup>

**Blast Radius:** <one-word: low | medium | high | isolated | global>

<1 concise sentence on potential ramifications, schema changes, or new env vars>
```
