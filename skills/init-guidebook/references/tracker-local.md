# Local Markdown Tracker Protocol

Use this protocol when the student selects Local Markdown tracking during `/init-guidebook`. Write a configured copy of these rules into `docs/agents/tracker.md`.

---

## 1. Directory & One-File-Per-Ticket Layout

Store all Version `<N>` tickets under `docs/tickets/v<N>/` with **strictly one file per ticket**:

```text
docs/tickets/
└── v<N>/
    ├── 00-index.md          # Parent Version <N> overview + checklist
    ├── 01-<slug>.md         # Ticket 01
    ├── 02-<slug>.md         # Ticket 02
    └── ...
```

Never combine multiple tickets into a single backlog markdown file.

---

## 2. Parent Index Template (`docs/tickets/v<N>/00-index.md`)

```markdown
# Version <N>: <Version Title>

**Status:** open | shipped
**Goal:** <3-5 sentence summary of what Version N adds>

## Ticket Order & Dependencies
- [ ] [01 - <Title>](01-<slug>.md) — Blocked by: None
- [ ] [02 - <Title>](02-<slug>.md) — Blocked by: 01-<slug>
```

---

## 3. Ticket File Template (`docs/tickets/v<N>/<NN>-<slug>.md`)

```markdown
# <NN> - <Ticket Title>

- **ID:** `v<N>-<NN>`
- **Status:** `open`
- **Parent:** `docs/tickets/v<N>/00-index.md`
- **Blocked by:** `None` (or comma-separated ticket paths, e.g., `docs/tickets/v<N>/01-<slug>.md`)

REQUIRED VISUAL ASSET: <filename>.png (or None)

## File Boundaries
- **CREATE:** `<path>` (or None)
- **SURGICAL EDIT:** `<path>` (or None)
- **DO NOT TOUCH:** `<paths>`

## Context7 MCP Targets
- `<library-or-framework>`

## Implementation Notes & Acceptance Criteria
- <Concrete requirement 1>
- <Concrete requirement 2>

## What You Will See When Done (Demo)
<One plain-English behavior the student can test themselves>

## Closeout Log
<!-- Populated at closeout before setting Status to done -->
```

---

## 4. Fetching & Blocker Verification (`/build-ticket`)

1. Read the exact ticket file `docs/tickets/v<N>/<NN>-<slug>.md`. State its exact `ID` and title; halt if the target is ambiguous.
2. Read every file listed under **Blocked by**. Confirm each blocker file has `**Status:** \`done\``. If any blocker is `open` or `in-progress`, stop and tell the student which ticket must finish first.

---

## 5. Comment-Before-Close Protocol

Never mark a ticket `done` without logging evidence first:

1. Append a **Closeout Log** entry to `docs/tickets/v<N>/<NN>-<slug>.md`:
   - Changed files
   - Checks run (`lint`, `typecheck`, tests)
   - Manual demo verified (`Yes`)
   - Mastery check result (`mastered` | `needs-review`)
2. Update `**Status:** \`open\`` to `**Status:** \`done\`` in `docs/tickets/v<N>/<NN>-<slug>.md`.
3. Check off `- [x]` on the corresponding line in `docs/tickets/v<N>/00-index.md`.

---

## 6. Version Completion Gate (`/ship-version`)

Inspect every `docs/tickets/v<N>/<NN>-*.md` file (excluding `00-index.md`). Every ticket must show `**Status:** \`done\`` before running the shipping audit. Close `00-index.md` (`**Status:** shipped`) during final Git closeout.
