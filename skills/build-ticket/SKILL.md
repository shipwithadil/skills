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
4. **Env Pre-Flight Check (Zero Secret Access):** Never read, open, or inspect `.env.local` (or print key lengths from it). If the ticket depends on runtime or build environment variables listed in `.env.example` (non-secret placeholders only), list those key names and ask the **student** to confirm they have populated them in `.env.local` locally. If any key is missing or `.env.local` is not created yet, pause cleanly and guide the student through `/setup-env` first (never ask them to paste secrets into chat).

**Completion criterion:** Exact ticket ID/title is confirmed, zero open blockers remain, and the student confirms any required `.env.example` keys are set in `.env.local` (never read by the agent).

## Step 2: Visual Gate

Inspect the ticket for `REQUIRED VISUAL ASSET: <filename>.png`. When an asset filename is present (not `None`), load `references/visual-gate.md` and verify the PNG exists in `docs/designs/` or is attached in chat before writing any UI code; otherwise `STOP-AND-ASK` immediately.

**Completion criterion:** Ticket either requires no visual asset or its required PNG is verified available.

## Step 3: Stage 1 — Pre-Code Deep Understanding Briefing

Mandatory before writing any code (unless `--fast` is explicitly passed). Teach the student from start to finish in plain English (defining any technical term on first use) using these 4 parts from `docs/agents/mentor-protocol.md`:

1. **The Big Picture & How It Fits Together:** Explain what this ticket builds, what earlier ticket/layer it plugs into, and what upcoming feature(s) will depend on it.
2. **Core Concepts You Are Learning Here:** Name 1–3 engineering concepts/patterns in this ticket (e.g., singleton DB caching, server vs. client boundaries, route guards) and briefly explain *why* real production apps use this approach instead of naive alternatives.
3. **Start-to-Finish Build Plan:** Walk through the exact sequence of files (`CREATE` / `SURGICAL EDIT`, respecting `DO NOT TOUCH`), each file's single responsibility, and how data or user actions will flow across them.
4. **Pause for Understanding (Anti-Spoon-Feeding Gate):** Ask the student if anything feels unclear or if they want to explore *why* a design choice was made before replying `GO` to begin coding.

- **Default:** Wait for the student's `GO` confirmation before editing.
- **`--fast`:** Print a compact 4-part summary covering those items and proceed immediately.

**Completion criterion:** Pre-code deep understanding briefing is delivered and `GO` is confirmed (or `--fast` applied).

## Step 4: Stage 2 — Guided Implementation (Think Out Loud, Don't Dump Silently)

1. Run a Context7 docs lookup (or official documentation fallback if Context7 is unavailable) for the ticket's libraries/SDKs before writing code.
2. Implement complete, runnable code strictly inside the ticket's `CREATE` and `SURGICAL EDIT` boundaries while respecting `DO NOT TOUCH`.
3. As each file is created or edited, narrate `[step/total] Action -> Impact` with a brief 1–2 sentence plain-English callout connecting the code back to the Stage 1 mental model and flagging any subtle gotcha. Mask any secrets as `<REDACTED_PLACEHOLDER>`.

**Completion criterion:** All planned edits are complete inside ticket boundaries with APIs verified against docs and per-file mental-model callouts delivered.

## Step 5: Automated Verification

1. Run `lint` and `typecheck` scripts from `package.json`.
2. When the ticket implements pure logic, backend services, or API handlers, load `references/testing-guide.md` and write/run targeted unit tests.

**Completion criterion:** `lint`, `typecheck`, and any required targeted tests pass without errors.

## Step 6: Stage 3 — Post-Code Walkthrough & Hands-On Verification

Deliver Stage 3 of `docs/agents/mentor-protocol.md`:
1. Trace the finished feature end-to-end (step-by-step what happens when the user or server runs it, with What Just Changed and a 5–15 line Key Logic Spotlight).
2. Provide clear numbered hands-on verification steps matching the ticket's Demo line so the student observes the real behavior themselves. Put terminal commands on **separate lines** (never chain with `&&` or `;` in PowerShell so failures never scroll off-screen). Wait for the student to confirm the manual check passes (recommend `/debug-coach` if an error occurs).

**Completion criterion:** End-to-end trace is delivered and the student confirms their hands-on verification passed.

## Step 7: Active-Recall Mastery Check & Closeout

1. Load `references/mastery-check.md` and ask **1–2 concise, open-ended active-recall questions** (no passive Yes/No prompts), asking the student to explain *in their own words* why a key piece works or what would break if it were removed. Immediately after the questions, **always** print this loud footer so the student never closes the chat early:
   > ⏳ **STATUS: Ticket #<id> is STILL OPEN** — reply with your answers to finish closeout (or reply `REVIEW LATER` to log as `needs-review` for `/ship-version` and close now).
2. Give warm corrective feedback on any partial gap (or pause with the 3 recovery pathways in `docs/agents/mentor-protocol.md` if the student is stuck).
3. Log the result (`mastered` or `needs-review`) in `docs/context/learning-log.md`, update `docs/context/progress-tracker.md`, and explicitly close the ticket per `docs/agents/tracker.md`.
4. **Only after** the GitHub/tracker closeout succeeds, print this exact closing banner:
   > ✅ **TICKET `#<id>` CLOSED — Open a FRESH chat and run `/build-ticket <next>`**

**Completion criterion:** Active-recall check is completed (with the loud `STILL OPEN` footer shown while waiting), `learning-log.md` and `progress-tracker.md` are updated, the ticket is closed in the tracker, and the `TICKET #<id> CLOSED` banner is printed.
