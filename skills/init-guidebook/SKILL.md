---
name: init-guidebook
description: "Bootstrap a classroom repository once in V0 with tracker choice, mentor protocol, reconciled docs/context/, and AGENTS.md."
disable-model-invocation: true
---

# Init Guidebook (V0 Setup)

Initialize a student repository once in Version 0 so every subsequent version (`V1..VN`) runs on verified disk truth, a single chosen ticket tracker, and shared mentor rules.

## Step 1: Pre-Flight & Disk Inspection

1. Run non-destructive checks for local tools: `node -v`, `git --version`, `git remote -v`, `gh --version`, and `gh auth status`.
2. Inspect **only non-secret** files on disk: `package.json`, framework configs (`tsconfig.json`, `next.config.*`, `vite.config.*`, etc.), `.gitignore`, `.env.example` (placeholder keys only), `guidebooks/v0-foundation.md`, and any existing `AGENTS.md`, `CLAUDE.md`, or `docs/` files.
3. Never read `.env.local`, `.env`, or any file containing live credentials. Use `<YOUR_...>` placeholders whenever referencing config keys, and treat missing files as absent rather than guessing stack details.

**Completion criterion:** Tool availability, git/GitHub remote status, and disk-verified stack facts are gathered with zero assumed packages or scripts.

## Step 2: Confirm Option C Tracker Choice

Present the two supported trackers and recommend one based on Step 1:

- **If `gh auth status` succeeds and a GitHub `origin` remote exists:** Recommend **GitHub Issues** (`references/tracker-github.md`), with **Local Markdown** (`references/tracker-local.md`) as the offline alternative.
- **Otherwise:** Recommend **Local Markdown** (`docs/tickets/`), and show the 2-command GitHub setup option (`gh auth login` then `gh repo create <github-owner>/<repo-name> --private --source=. --push`) for the student to run only if they explicitly choose GitHub Issues.

Wait for the student to confirm their tracker choice (and confirm explicitly before running any state-changing `git` or `gh` commands) before creating tracker files or remote resources.

**Completion criterion:** Student explicitly selects either GitHub Issues or Local Markdown tracking.

## Step 3: Scaffold Directories, Tracker & Mentor Protocol

1. Create `docs/agents/`, `docs/context/`, `docs/designs/`, `docs/maps/`, and `docs/state/`.
2. Check `.gitignore` (creating it if absent) and append any missing local skill install entries — `.agents/`, `.claude/`, `agent/`, and `skills-lock.json` — so local skill installs and updates never dirty `git status` across versions.
3. Load the chosen tracker specification (`references/tracker-github.md` or `references/tracker-local.md`) and write `docs/agents/tracker.md` populated with this repo's verified details (such as `<github-owner>/<repo-name>` for GitHub, or `docs/tickets/` for Local Markdown).
4. Read `references/mentor-protocol.md` and copy its shared rules into `docs/agents/mentor-protocol.md` (if `docs/agents/mentor-protocol.md` already exists, review and preserve any student customizations).

**Completion criterion:** `docs/agents/tracker.md`, `docs/agents/mentor-protocol.md`, and all `docs/` working directories exist on disk, and `.gitignore` contains `.agents/`, `.claude/`, `agent/`, and `skills-lock.json`.

## Step 4: Reconcile 6-File `docs/context/` Against Disk Truth

Create or update all six files under `docs/context/` using only verified facts from `package.json`, config files, directory tree, and `guidebooks/v0-foundation.md`:

1. `docs/context/project-overview.md` — plain-English app purpose, target users, domain glossary, and current version (`V0`).
2. `docs/context/architecture.md` — verified runtime, dependencies, folder map, and available npm/CLI scripts.
3. `docs/context/code-standards.md` — lint/typecheck rules, file boundaries, and project coding conventions.
4. `docs/context/ui-context.md` — UI framework, styling/tokens setup, and the `docs/designs/` visual gate workflow.
5. `docs/context/progress-tracker.md` — `V0` bootstrap status and active ticket ledger.
6. `docs/context/learning-log.md` — initialized with the table header from `references/mentor-protocol.md`.

**Completion criterion:** All six `docs/context/*.md` files exist and contain zero unverified dependencies, routes, or scripts.

## Step 5: Write Canonical `AGENTS.md` & Conditionally Link `CLAUDE.md`

1. Confirm with the student, then write a concise canonical `AGENTS.md` (~60–90 lines) at repository root containing:
   - Pointer index to `docs/context/*`, `docs/agents/tracker.md`, and `docs/agents/mentor-protocol.md`.
   - **Visual Gate:** Stop before coding UI when a ticket specifies `REQUIRED VISUAL ASSET: <filename>.png` and the PNG is missing from `docs/designs/` or chat attachments.
   - **Context7 Docs Check:** Verify unfamiliar third-party APIs against Context7 docs before writing implementation code.
   - **Git & DB Guardrails:** Mask all secrets as `<REDACTED_PLACEHOLDER>` and avoid destructive commands (`git push --force`, `git reset --hard`, `git clean -fd`, `git branch -D`, `git checkout .`, `git restore .`, `DROP TABLE`, `TRUNCATE`).
   - **2-Strike Circuit Breaker:** After 2 consecutive failed fix attempts on the same bug, stop editing and switch to `/debug-coach`.
   - **Zero Post-Snapshot Patch Rule:** Update `docs/context/*` first, then generate `docs/state/v<N>-reality.md` strictly as the final write before committing a shipped version.
2. Check whether `CLAUDE.md` already exists on disk. Only if `CLAUDE.md` already exists, ensure it references `@AGENTS.md`; leave it uncreated if absent.

**Completion criterion:** `AGENTS.md` is 60–90 lines with all five core rules, and `CLAUDE.md` includes `@AGENTS.md` if and only if `CLAUDE.md` existed beforehand.

## Step 6: Print Beginner Orientation & Handoff

1. Print a short orientation table explaining `.gitignore`, `.env.example`, `AGENTS.md`, `docs/context/`, and `docs/agents/`.
2. Direct the student to the exact next step:
   - If `.env.example` exists and the student has not configured `.env.local` yet, recommend running `/setup-env` next (do not read `.env.local` yourself).
   - Otherwise tell the student to run `/map-version` when ready to plan Version 1 (`V1`).

**Completion criterion:** Orientation table and concrete next-command handoff are presented to the student.
