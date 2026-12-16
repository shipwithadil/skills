# Build with Adil Skills

Student-first local coding and mentorship skill pack for versioned app build guidebooks (`V0` through `VN`).

Designed around four core pillars:
- **3-Stage Mentor Loop:** Pre-Execution Briefing, Docs-Grounded Implementation, and Post-Execution Analysis with manual verification.
- **Visual Progress Maps:** Planned Mermaid architecture + Ticket Dependency DAGs before coding, and shipped Markdown + interactive browser HTML maps after shipping.
- **Active Mastery Checks:** Code-grounded comprehension checks after every ticket and cumulative version recaps logged in `docs/context/learning-log.md`.
- **Option C Ticket Tracking:** Choose **GitHub Issues** (`gh` sub-issues & blockers) or **Local Markdown** (`docs/tickets/v<N>/<NN>-<slug>.md`), with one shared protocol.

---

## Install

### Full Pack (Recommended)

```bash
npx skills@latest add shipwithadil/skills --all
```

*(Short alias: `npx skills a shipwithadil/skills --all`)*

### Single Skill

```bash
npx skills@latest add shipwithadil/skills --skill=init-guidebook
```

### Pin a Cohort Release

```bash
npx skills@latest add shipwithadil/skills@v1.0.1 --all
```

### Update Later

```bash
npx skills@latest update
```

*(Re-run `npx skills@latest add shipwithadil/skills --all` whenever new skills are added to the pack.)*

> **Pick One Route:** Install via **either** `npx skills` **or** a managed plugin—never both at the same time—to avoid duplicate slash commands.

---

## Skill Directory

### User-Invoked (8 Skills)

**Build Loop**
- [`init-guidebook`](skills/init-guidebook/SKILL.md) — Bootstrap `V0` tracker (`GitHub Issues` or `Local Markdown`), `AGENTS.md`, `docs/agents/`, and 6-file `docs/context/`.
- [`map-version`](skills/map-version/SKILL.md) — Plan Version `N` into `docs/maps/v<N>-architecture.md` and dependency-ordered atomic tickets.
- [`build-ticket`](skills/build-ticket/SKILL.md) — Implement one ticket in a fresh chat with Visual Gate, Context7 docs check, tests, and Mastery Check.
- [`debug-coach`](skills/debug-coach/SKILL.md) — Reproduce errors live, explain root causes plainly, apply 1 surgical fix, and enforce the 2-Strike Triage Packet.
- [`ship-version`](skills/ship-version/SKILL.md) — Run a single-pass two-axis audit, generate `docs/maps/v<N>-map.html`, snapshot `docs/state/v<N>-reality.md`, and tag `v<N>-stable`.

**Support & Clarity**
- [`ask-adil`](skills/ask-adil/SKILL.md) — Route students across all 9 skills and guide chat hygiene (stay vs. fresh chat vs. compact).
- [`simplify`](skills/simplify/SKILL.md) — Re-explain the last message in plain Simplified Technical English with one everyday analogy.
- [`code-walkthrough`](skills/code-walkthrough/SKILL.md) — Read-only line-by-line code tour with callers/callees diagram and 2 open-ended active-recall questions.

### Model-Invoked (1 Skill)

- [`setup-env`](skills/setup-env/SKILL.md) — Auto-triggers whenever missing `.env` / `.env.local` keys, OAuth credentials, or GitHub Actions secrets block progress (and is also directly invokable as `/setup-env`). Generates a terminal-only bash wizard (`scripts/setup-env.sh`) so secrets never enter AI chat.

---

## Student Workflow Cheat Sheet

1. **Version 0 (One-Time Setup):**
   - Run `/init-guidebook` to pick GitHub Issues or Local Markdown tracking and initialize `docs/context/` + `AGENTS.md`.
   - Run `/setup-env` (or let it auto-trigger) if `.env.example` or workflows require API keys.
2. **Versions `V1..VN` (Repeat Per Version):**
   - Run `/map-version` once to review the planned architecture and create atomic tickets (`CREATE TICKETS`).
   - Open a **fresh chat for each ticket** and run `/build-ticket <ticket>` until all Version `N` tickets are done.
   - Run `/ship-version <N>` at the end of the version to audit, build visual maps, update `docs/state/v<N>-reality.md`, and tag `v<N>-stable`.
3. **Anytime Helpers:**
   - Stuck on an error? Run `/debug-coach`.
   - Jargon feeling heavy? Run `/simplify`.
   - Want to understand a file? Run `/code-walkthrough <file>`.
   - Unsure what comes next? Run `/ask-adil`.

**Windows Note:** When running `/setup-env` generated wizards (`scripts/setup-env.sh` or `bash -n`) on Windows without WSL, use **Git Bash** (`"C:\Program Files\Git\bin\bash.exe"` or the Git Bash terminal).

---

## Maintainer Guide

- **Validate frontmatter, `openai.yaml` parity, and plugin version sync:**
  ```bash
  npm run validate
  ```
- **Sync `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json` versions from `package.json`:**
  ```bash
  npm run sync-plugin-version
  ```
- **Tag a release:**
  ```bash
  git tag v1.0.1
  git push origin v1.0.1
  ```
- **Maintainer-only skills:** [`maintainer/pack-retro/SKILL.md`](maintainer/pack-retro/SKILL.md) is intentionally excluded from `.claude-plugin/plugin.json` and student `npx skills` installs.
