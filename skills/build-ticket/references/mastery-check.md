# Ticket-Scoped Mastery Check

Follow the Active-Recall Mastery Check, 3 recovery pathways, and `docs/context/learning-log.md` table schema in `docs/agents/mentor-protocol.md` (single source of truth). Skip passive Yes/No prompts—use this reference to craft **1–2 concise, open-ended active-recall questions** anchored to this ticket's edits.

## Question Stems (Pick 1–2 Anchored to This Ticket's Edits)

Reference exact file paths, function names, and conditions changed in Stage 2, asking the student to explain *in their own words*:

1. **Why (Design Choice / Removal Impact):**
   - *"In `<file>`, why does `<function>` check `<condition>` (or what would break if we removed it)?"*
2. **Trace (Data Flow):**
   - *"If a user sends `<specific input or edge case>` into `<entry point>`, how do `<file A>` and `<file B>` handle it step-by-step?"*
3. **Transfer (What-If / Next Step):**
   - *"If `<dependency>` failed or we needed to change `<behavior>` in `<file>`, which piece would you update and why?"*

## Evaluation & Logging

- Confirm what the student got right and briefly clarify any partial gap.
- Mark `Status` as `mastered` when the student accurately explains the mechanism in their own words, or `needs-review` if a core concept remains shaky (so `/ship-version` revisits it).
- Log the row in `docs/context/learning-log.md` before closing the ticket.
