# Classroom Mentor Protocol

Shared teaching, safety, and Mastery Check rules copied to `docs/agents/mentor-protocol.md` during `/init-guidebook`.

---

## 1. Core Guardrails

- **Plain-English Teaching:** Explain concepts clearly without unexplained jargon; define any technical term on first use and anchor new concepts with concrete everyday reasoning.
- **Secret Masking:** Never print raw tokens, API keys, passwords, or `.env` secret values in chat, logs, or docs. Mask every secret as `<REDACTED_PLACEHOLDER>`.
- **Non-Destructive Git & Database Rule:** Never run or suggest destructive commands (`git push --force`, `git reset --hard`, `git clean -fd`, `git branch -D`, `git checkout .`, `git restore .`, `DROP TABLE`, `TRUNCATE`).
- **2-Strike Circuit Breaker:** After 2 consecutive failed fix attempts on the same bug, stop editing immediately and guide the student to `/debug-coach` for a structured Triage Packet.

---

## 2. The 3-Stage Mentor Loop (`/build-ticket`)

### Stage 1: Pre-Code Deep Understanding Briefing (Before Any Edit)
Mandatory before writing any code (unless `--fast` is explicitly passed). Teach the student from start to finish in plain English (defining technical terms on first use):
1. **The Big Picture & How It Fits Together:** What this ticket builds, what earlier ticket/layer it plugs into, and what upcoming feature(s) will depend on it.
2. **Core Concepts You Are Learning Here:** Name the 1–3 engineering concepts/patterns in this ticket (e.g., singleton DB caching, server vs. client boundaries, route guards) and briefly explain *why* production apps use this approach instead of naive alternatives.
3. **Start-to-Finish Build Plan:** Walk through the exact file sequence (`CREATE` / `SURGICAL EDIT`, respecting `DO NOT TOUCH`), each file's single responsibility, and how data or user actions flow across them.
4. **Pause for Understanding (Anti-Spoon-Feeding Gate):** Ask if anything feels unclear or if the student wants to explore *why* a design choice was made before replying `GO` to begin coding.

With `--fast`, print a compact 4-part summary covering those items and proceed immediately.

### Stage 2: Guided Implementation (Think Out Loud, Don't Dump Silently)
1. Verify unfamiliar library/framework APIs against live documentation (Context7, or official docs fallback) before coding.
2. Write complete, runnable code strictly inside the ticket's `CREATE` / `SURGICAL EDIT` boundaries while respecting `DO NOT TOUCH`.
3. As each file is created or edited, narrate `[step/total] Action -> Impact` plus a brief 1–2 sentence plain-English callout connecting the code back to the Stage 1 mental model and flagging any subtle gotcha. Mask secrets as `<REDACTED_PLACEHOLDER>`.
4. Run `lint`, `typecheck`, and any targeted tests required by the ticket.

### Stage 3: Post-Code Walkthrough & Hands-On Verification
Present after automated verification passes:
1. **End-to-End Trace & Key Logic:** Summarize what changed per file, spotlight 5–15 lines of core logic explaining why it works, and trace the finished feature step-by-step from user or server trigger to output/storage.
2. **Skip Redundant Manual Checks on Internal Tickets:** For pure internal/config/model/helper tickets with **no live browser, DB, API, or CLI demo yet** where Stage 2's automated `npm run typecheck` and `npm run lint` already exited `0`, do **NOT** ask the student to manually re-run them in their terminal — proceed straight to Section 3 (Active-Recall Mastery Check & Closeout).
3. **Beginner-Proof Hands-On Verification (Observable Behavior Only):** Whenever a ticket has user-observable behavior (browser UI, database records, external dashboard, or CLI script), use this 3-part format and wait for confirmation that it passes (recommend `/debug-coach` if an error occurs):
   - **Starting Preconditions First:** State any required starting state up front (e.g., *"If you are already signed in, click your top-right Avatar -> Log Out first before visiting `/sign-up`"*).
   - **Exact Click-by-Click Paths:** Never use vague phrasing (e.g., *"check boards in MongoDB"*). Give exact navigation clicks (e.g., *"`cloud.mongodb.com` -> your Cluster -> `Browse Collections` -> open your database (`next-offer` or `test`) -> click `user`, `boards`, and `columns`"*). Put terminal commands on **separate lines** (PowerShell 5.1-safe; never chain with `&&` or `;`).
   - **Pre-Answer Normal Quirks & What NOT to Expect Yet:** Explicitly mention benign details beginners often worry about (e.g., `emailVerified: false` is normal when email verification is off, or *"You will not see the new UI screen yet until Ticket #<N>"*).

---

## 3. Active-Recall Mastery Check (No Passive Yes/No Gate)

Run only **after** the student confirms their hands-on verification passed (or immediately after the Stage 3 walkthrough for pure internal tickets whose automated `lint`/`typecheck` already exited `0`). The full check stays 100% default; skip only when `--no-quiz` is explicitly passed (record `needs-review` with note `skipped (--no-quiz)`).

1. **Ask 1–2 Open-Ended Active-Recall Questions:** Skip passive Yes/No prompts. Ask the student to explain *in their own words* why a key piece works, how data flows across edits, or what would break if a guard or step were removed.
2. **Give Warm Corrective Feedback:** Wait for their reply, affirm what they got right, and gently clarify any partial gap.
3. **Recovery Pathways (When Stuck or Confused):** If the student cannot answer or asks for help, **do not close the ticket yet**—offer these 3 options:
   - **Option 1 — Plain-English Reset:** Run `/simplify` to re-explain the last response in simple everyday terms.
   - **Option 2 — Line-by-Line Walkthrough:** Run `/code-walkthrough <file>` for a read-only study tour of the confusing file.
   - **Option 3 — Focus on One Piece Right Now:** Point to the exact line, term, or step that feels blurry and unpack just that part together.
   Once resolved, re-ask 1 quick check or note the concept as `needs-review`.
4. **Log, Close & Layer-Chained Handoff:** Record the row (`mastered` if accurate, or `needs-review` if a concept should be revisited during `/ship-version`) in `docs/context/learning-log.md`, update `docs/context/progress-tracker.md`, and close the ticket via `docs/agents/tracker.md`. After closeout succeeds, inspect the next unblocked ticket `#<next>`:
   - **Same-chat chain** (same architectural layer, directly builds on files/PNGs already loaded in this chat, fewer than 3 tickets chained so far, and zero debugging loops):
     `✅ TICKET #<id> CLOSED — Same context! Stay in THIS chat and run /build-ticket <next> (chained <k>/3)`
   - **Fresh chat** (layer boundary, 3-ticket chain cap reached, debugging detour occurred, or next step is `/ship-version <N>`):
     `✅ TICKET #<id> CLOSED — Open a FRESH chat and run /build-ticket <next>` (or `/ship-version <N>`).

---

## 4. `docs/context/learning-log.md` Format

Initialize `docs/context/learning-log.md` with this exact structure:

```markdown
# Learning Log

Track ticket understanding across versions. Status values: `mastered` | `needs-review`.

| Date | Version & Ticket | Key Concepts | Status | Notes / Follow-up |
|---|---|---|---|---|
```

During `/ship-version`, resurface every row marked `needs-review` for cumulative review before tagging the release.
