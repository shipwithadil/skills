# Triage Packet Template (2-Strike Circuit Breaker)

Emit this copy-ready packet immediately after **2 consecutive failed fix attempts** on the same error. Stop editing files before generating this packet, and mask all secrets as `<REDACTED_PLACEHOLDER>`.

```markdown
## Debug Triage Packet (2-Strike Halt)

### 1. Symptom & Repro Command
- **Command run:** `<exact command>`
- **Expected behavior:** `<what should happen>`
- **Observed failure:** `<1-2 sentence plain-English summary>`

### 2. Masked Error Output
```text
<exact error / stack trace with any secrets masked as <REDACTED_PLACEHOLDER>>
```

### 3. Recent Changes (`git diff --stat`)
```text
<short summary of modified files and relevant lines>
```

### 4. Failed Fix Attempts
1. **Attempt 1:** `<file & change tried>` -> **Result:** `<why it still failed>`
2. **Attempt 2:** `<file & change tried>` -> **Result:** `<why it still failed>`

### 5. Suspected Boundary & Next Step
- **Likely boundary:** `<file(s) / function(s) involved>`
- **Recommended next step:** Open a fresh chat with `/debug-coach` and paste this packet, or inspect `<specific state/config>` with your mentor before making further edits.
```
