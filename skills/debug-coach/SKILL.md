---
name: debug-coach
description: "Diagnose bugs from live error reproduction with plain-English explanations, surgical fixes, and a 2-strike triage circuit breaker."
argument-hint: "[error-message-or-failing-command]"
disable-model-invocation: true
---

# Debug Coach

Help the student understand and fix bugs safely from live reproduction evidence without guesswork or destructive resets.

## Step 1: Soft Context Load & Light-vs-Heavy Triage

1. Read `AGENTS.md` and `docs/agents/mentor-protocol.md` if they exist on disk (continue normally if `/init-guidebook` has not run yet).
2. Classify the failure:
   - **Light (obvious typo, missing import, syntax error):** Fix cleanly, give a 2-line plain-English explanation, and re-run the check to finish.
   - **Heavy (runtime failure, failing test, type/build error, unexpected state):** Continue to Step 2.

**Completion criterion:** Context rules are loaded if present and failure is resolved (Light) or routed into Heavy triage.

## Step 2: Phase-1 Red-Capable Repro Gate

1. Run the exact failing command (or capture the exact error output) and inspect `git diff` **before** proposing causes or editing any file.
2. Mask every token, password, or key in command outputs or explanations as `<REDACTED_PLACEHOLDER>`.

**Completion criterion:** Live red reproduction output and `git diff` context are directly observed.

## Step 3: Plain-English Diagnosis (Before Editing)

Before modifying code, state clearly:
1. **What broke** in plain English.
2. **Exact cause** (file path, line/symbol, and mechanism).
3. **Single surgical fix** you plan to apply.

**Completion criterion:** Diagnosis and single planned fix are presented before editing begins.

## Step 4: Surgical Fix, Cleanup & Verification

1. Apply **one** surgical fix strictly scoped to the root cause. Never use destructive Git or database commands (`git push --force`, `git reset --hard`, `git clean -fd`, `git branch -D`, `git checkout .`, `git restore .`, `DROP TABLE`, `TRUNCATE`).
2. If temporary diagnostic logging is needed, prefix every probe with `[DEBUG-xxxx]` and remove all `[DEBUG-xxxx]` lines (verified by search) before concluding.
3. Re-run the exact repro command (plus `lint`/`typecheck` if present in `package.json`).

**Completion criterion:** Repro command passes green and zero `[DEBUG-xxxx]` probes remain on disk.

## Step 5: Hard 2-Strike Circuit Breaker

Track consecutive failed fix attempts on the same error:

- If **2 consecutive fix attempts fail**, stop editing files immediately.
- Load `references/triage-packet.md` and output a complete, copy-ready **Triage Packet** summarizing the repro command, masked error, `git diff`, both failed attempts, and recommended next action.

**Completion criterion:** Bug is verified green, or editing halted after Strike 2 with a complete Triage Packet delivered.
