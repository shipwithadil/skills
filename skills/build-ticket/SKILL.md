---
name: build-ticket
description: "Implement one atomic classroom ticket end-to-end with visual gating, 3-stage mentoring, verification, and mastery check."
argument-hint: "<ticket-id-or-path> [--fast]"
disable-model-invocation: true
---

# Build Ticket

Implement exactly one ticket in a fresh chat using the shared tracker and mentor protocols.

## Step 1: Precondition, Exact Fetch & Blocker Guard

1. Verify `docs/agents/tracker.md` exists on disk. If missing, stop and tell the student to run `/init-guidebook` first.
2. Read `docs/agents/tracker.md` and `docs/agents/mentor-protocol.md`.
3. Fetch the exact target ticket using `docs/agents/tracker.md`, state its exact ticket ID and title (stop and ask if ambiguous), and verify every blocking ticket is closed/`done` before coding.

**Completion criterion:** Exact ticket ID/title is confirmed and zero open blockers remain.

## Step 2: Visual Gate

Inspect the ticket for `REQUIRED VISUAL ASSET: <filename>.png`. When an asset filename is present (not `None`), load `references/visual-gate.md` and verify the PNG exists in `docs/designs/` or is attached in chat before writing any UI code; otherwise `STOP-AND-ASK` immediately.

**Completion criterion:** Ticket either requires no visual asset or its required PNG is verified available.

## Step 3: Stage 1 — Pre-Execution Briefing

Follow Stage 1 of `docs/agents/mentor-protocol.md` (2-sentence mission, flow trace, 1–3 file blast radius, 1 analogy).

- **Default:** Pause for the student's confirmation before editing.
- **`--fast`:** Print a compact 4-line summary covering those four items and proceed immediately.

**Completion criterion:** Pre-execution briefing is delivered and confirmed (or `--fast` applied).

## Step 4: Stage 2 — Docs Lookup & Grounded Implementation

1. Run a Context7 docs lookup (or official documentation fallback if Context7 is unavailable) for the ticket's libraries/SDKs before writing code.
2. Implement complete, runnable code strictly inside the ticket's `CREATE` and `SURGICAL EDIT` boundaries while respecting `DO NOT TOUCH`, narrating `[step/total] Action -> Impact`. Mask any secrets as `<REDACTED_PLACEHOLDER>`.

**Completion criterion:** All planned edits are complete inside ticket boundaries with APIs verified against docs.

## Step 5: Automated Verification

1. Run `lint` and `typecheck` scripts from `package.json`.
2. When the ticket implements pure logic, backend services, or API handlers, load `references/testing-guide.md` and write/run targeted unit tests.

**Completion criterion:** `lint`, `typecheck`, and any required targeted tests pass without errors.

## Step 6: Stage 3 — Post-Execution Analysis & Manual Demo

Deliver Stage 3 of `docs/agents/mentor-protocol.md` (What Just Changed, 5–15 line Key Logic Spotlight, Data-Flow Replay, and numbered Test It Yourself steps matching the ticket's Demo line). Wait for the student to confirm the manual check passes (recommend `/debug-coach` if an error occurs).

**Completion criterion:** Student confirms their manual "Test It Yourself" check passed.

## Step 7: Mastery Check & Closeout

1. Load `references/mastery-check.md` and execute the ticket-scoped Mastery Check following the Yes/No gate and `docs/context/learning-log.md` format defined in `docs/agents/mentor-protocol.md`.
2. After student confirmation and Mastery Check completion, append the row to `docs/context/learning-log.md`, update `docs/context/progress-tracker.md`, and explicitly close the ticket per `docs/agents/tracker.md`.

**Completion criterion:** `learning-log.md` and `progress-tracker.md` are updated and the ticket is closed in the tracker.
