# Ticket-Scoped Mastery Check

Follow the Yes/No Self-Assessment Gate, 3 recovery pathways, and `docs/context/learning-log.md` table schema in `docs/agents/mentor-protocol.md` (single source of truth). Use this reference to craft **2–3 code-grounded questions** when the student answers `Yes`.

## Question Stems (Pick 2–3 Anchored to This Ticket's Edits)

Reference exact file paths, function names, and conditions changed in Stage 2:

1. **Why (Design Choice):**
   - *"In `<file>`, why did we validate/check `<condition>` inside `<function>` instead of letting `<downstream step>` run directly?"*
2. **Trace (Data Flow):**
   - *"If a user sends `<specific input or edge case>` into `<entry point>`, which files/functions run in order and what comes back?"*
3. **Transfer (What-If / Next Step):**
   - *"If we needed to change `<behavior>` or if `<dependency>` returned an error in `<file>`, which line/block would you update and why?"*

## Evaluation & Logging

- Confirm what the student got right and briefly clarify any partial gap.
- Mark `Status` as `mastered` when the student accurately explains the mechanism in their own words, or `needs-review` if a core concept remains shaky (so `/ship-version` revisits it).
- Log the row in `docs/context/learning-log.md` before closing the ticket.
