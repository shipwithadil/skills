---
name: build-ticket
description: "Implement one atomic classroom ticket end-to-end with visual gating, 3-stage mentoring, verification, and mastery check."
argument-hint: "<ticket-id-or-path> [--fast] [--no-quiz]"
disable-model-invocation: true
---

# Build Ticket

Implement one ticket using the shared tracker and mentor protocols (in a fresh chat or as part of a 2–3 ticket same-layer chain).

## Step 1: Precondition, Exact Fetch & Blocker Guard

1. Verify `docs/agents/tracker.md` exists on disk. If missing, stop and tell the student to run `/init-guidebook` first.
2. Read `docs/agents/tracker.md` and `docs/agents/mentor-protocol.md`.
3. Fetch the exact target ticket using `docs/agents/tracker.md`, state its exact ticket ID and title (stop and ask if ambiguous), and verify every blocking ticket is closed/`done` before coding.
4. **Silent Automatic Env Pre-Flight (Zero Secret Exposure):** Run this check **ONLY** on tickets that actually execute runtime, database, auth, or `npm run build` commands (skip completely on pure type/model/config tickets that do not load env vars). When required, check programmatically whether required key names from `.env.example` are present and non-empty in `.env.local` — never read, print, or log secret values or line lengths (keep commands PowerShell 5.1-safe, one command per line, outputting only `SET` or `MISSING` status per key name; never add arbitrary file-import credential flows).
   - **All required keys `SET`:** Print one quiet line (`Env Pre-Flight: All required keys SET ✅`) and **do NOT pause** to ask the user to confirm `.env.local`.
   - **Any required key `MISSING` (or `.env.local` absent):** Pause cleanly and route the student to `/setup-env` first (never ask them to paste secrets into chat).

**Completion criterion:** Exact ticket ID/title is confirmed, zero open blockers remain, and any ticket needing env vars either passes the silent key-presence check (`SET ✅`) or pauses cleanly to route to `/setup-env` (zero secret values exposed).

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
2. **Pure internal/config/model/helper tickets:** If the ticket has **no live browser, DB, API, or CLI demo yet** AND Step 5's automated `npm run typecheck` and `npm run lint` already exited `0`, do **NOT** ask the student to manually re-run `npm run typecheck` and `npm run lint` in their terminal. Proceed straight from the Stage 3 Walkthrough + Key Logic Spotlight to Step 7 (Active-Recall Mastery Check & Closeout).
3. **Tickets with user-observable behavior (UI, DB, external dashboard, or CLI script):** Provide beginner-proof Hands-On Verification using this 3-part format, then wait for the student to confirm it passed (recommend `/debug-coach` if an error occurs):
   - **Starting Preconditions First:** State any required starting state up front (e.g., *"If you are already signed in, click your top-right Avatar -> Log Out first before visiting `/sign-up`"*).
   - **Exact Click-by-Click Paths:** Never use vague phrasing (e.g., *"check boards in MongoDB"*). Give exact navigation clicks (e.g., *"`cloud.mongodb.com` -> your Cluster -> `Browse Collections` -> open your database (`next-offer` or `test`) -> click `user`, `boards`, and `columns`"*). Put any terminal commands on **separate lines** (PowerShell 5.1-safe; never chain with `&&` or `;`).
   - **Pre-Answer Normal Quirks & What NOT to Expect Yet:** Explicitly mention benign details beginners often worry about (e.g., `emailVerified: false` is normal when email verification is off, or *"You will not see the new UI screen yet until Ticket #<N>"*).

**Completion criterion:** End-to-end trace and Key Logic Spotlight are delivered, and either the student confirms the 3-part Hands-On Verification passed or the ticket has no observable behavior yet with automated `lint`/`typecheck` already passing (`0`).

## Step 7: Active-Recall Mastery Check & Closeout

1. **Default (active-recall check ON):** Load `references/mastery-check.md` and ask **1–2 concise, open-ended active-recall questions** (no passive Yes/No prompts), asking the student to explain *in their own words* why a key piece works or what would break if it were removed. Immediately after the questions, **always** print this loud footer so the student never closes the chat early:
   > ⏳ **STATUS: Ticket #<id> is STILL OPEN** — reply with your answers to finish closeout (or reply `REVIEW LATER` to log as `needs-review` for `/ship-version` and close now).
   - **`--no-quiz` override (explicit author/speed-test flag only):** If `--no-quiz` was explicitly passed, skip asking Mastery Check questions, log `needs-review` with note `skipped (--no-quiz)` in `docs/context/learning-log.md`, and proceed directly to steps 3–4 without pausing for a reply. (Never skip by default.)
2. Give warm corrective feedback on any partial gap (or pause with the 3 recovery pathways in `docs/agents/mentor-protocol.md` if the student is stuck).
3. Log the result (`mastered` or `needs-review`) in `docs/context/learning-log.md`, update `docs/context/progress-tracker.md`, and explicitly close the ticket per `docs/agents/tracker.md`.
4. **Only after** the GitHub/tracker closeout succeeds, inspect the next unblocked ticket `#<next>` (or `/ship-version <N>` if none remain) and print the matching closing banner:
   - **Same-chat chain** — **only** when `#<next>` is in the **same architectural layer**, directly builds on files/PNGs already loaded in this chat, fewer than 3 tickets have been chained in this chat, and zero debugging loops occurred (`<k>` = total tickets closed in this chat, e.g., `1` or `2`):
     > ✅ **TICKET `#<id>` CLOSED — Same context! Stay in THIS chat and run `/build-ticket <next>` (chained `<k>/3`)**
   - **Fresh chat** — when crossing a layer boundary, when the 3-ticket chain cap is reached, after any debugging detour, or when the next step is `/ship-version <N>`:
     > ✅ **TICKET `#<id>` CLOSED — Open a FRESH chat and run `/build-ticket <next>`** *(or `/ship-version <N>`)*

**Completion criterion:** Active-recall check is completed (with the loud `STILL OPEN` footer shown while waiting) or explicitly bypassed via `--no-quiz` (logged as `needs-review` with `skipped (--no-quiz)`), `learning-log.md` and `progress-tracker.md` are updated, the ticket is closed in the tracker, and the matching same-chat or fresh-chat `TICKET #<id> CLOSED` banner is printed.
