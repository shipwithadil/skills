---
name: pack-retro
description: "Maintainer-only retrospective auditing bumpy build logs against writing-for-agents rules to improve skills, AGENTS.md, and linters."
argument-hint: "[session-log-or-diff]"
disable-model-invocation: true
---

# Pack Retro (Maintainer Only)

Audit a bumpy build session log, diff, or recurring failure pattern to strengthen the **agent environment** (`AGENTS.md`, guidebooks, `SKILL.md` files, and deterministic lint/CI checks)—never app feature code.

## Step 1: Gather Failure Evidence

Read the provided session log, `git diff`, or reported friction points alongside the relevant `SKILL.md` files, `AGENTS.md`, and `docs/context/code-standards.md`.

**Completion criterion:** Concrete failure symptoms and the exact instruction files involved are identified.

## Step 2: Apply the `writing-for-agents` Audit Rubric

Evaluate each failure against these five checks:
1. **Mechanical vs. Judgement Triage:** Route repeatable mechanical failures (YAML errors, missing headers, banned patterns) to deterministic scripts/linters/CI; route taste or architectural judgement calls to `code-standards.md` or `AGENTS.md`.
2. **No-Op Sentence Deletion Test:** Flag any instruction the model already obeys by default and delete the entire sentence rather than trimming words.
3. **Positive Prompting:** Convert negative bans into explicit target behaviors so the unwanted action is not primed.
4. **Sharp Completion Criteria:** Replace fuzzy step bounds ("when understood") with binary, verifiable completion criteria.
5. **Progressive Disclosure Check:** Move branch-specific templates and checklists out of `SKILL.md` into `references/` behind clear triggers.

**Completion criterion:** Every friction point is classified and mapped to a concrete rubric improvement.

## Step 3: Propose Surgical Environment Patches

Present ranked, surgical diffs for `AGENTS.md`, `SKILL.md`, `references/`, guidebooks, or validation scripts, then run `npm run validate` after approved edits.

**Completion criterion:** Surgical improvement diffs are proposed (and validated if applied).
