# Reality Snapshot Template (`docs/state/v<N>-reality.md`)

**Zero Post-Snapshot Patch Rule:** Update all `docs/context/*.md` files first, then inspect disk truth and write `docs/state/v<N>-reality.md` **strictly as the final file write** before committing. If any file changes afterward, regenerate this snapshot.

```markdown
# Version <N> Reality Snapshot

- **Shipped Date:** <YYYY-MM-DD>
- **Target Tag:** `v<N>-stable`
- **Verified By:** `lint`, `typecheck`, `build` (all exit 0)

## 1. Verified Stack & Scripts (From `package.json`)
- **Runtime / Framework:** `<verified from disk>`
- **Key Dependencies:** `<exact versions from package.json>`
- **Scripts:** `<exact scripts from package.json>`

## 2. Live Disk Inventory
- **Pages / UI Routes:** `<actual files on disk>`
- **API Routes / Server Actions:** `<actual files on disk>`
- **Data / Schema Files:** `<actual files on disk>`
- **Tests:** `<actual test files on disk>`

## 3. Environment Keys Required (Names Only)
<!-- List key names from .env.example only; mask any placeholder values as <REDACTED_PLACEHOLDER> -->
- `<ENV_KEY_1>`
- `<ENV_KEY_2>`

## 4. Cumulative Capabilities (`V1..V{N}`)
- **V1..V{N-1}:** `<brief verified summary>`
- **V<N> Added:** `<brief verified summary>`
```
