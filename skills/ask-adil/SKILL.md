---
name: ask-adil
description: "Show the classroom skill map, check workflow rules, and route students to the right next command."
argument-hint: "[question-or-current-state]"
disable-model-invocation: true
---

# Ask Adil

Help the student pick the right classroom command and decide whether to stay in the current chat or start fresh.

## Step 1: Consult the Static 9-Skill Manifest

User-invoked skills (`disable-model-invocation: true`) are intentionally hidden from the model's auto-injected runtime skill list. Never claim any skill below is missing or uninstalled simply because it does not appear in the runtime list.

| Group | Command | When to Run |
|---|---|---|
| **Build Loop** | `/init-guidebook` | Once in V0 to choose a tracker and bootstrap `AGENTS.md` + `docs/context/` |
| **Build Loop** | `/map-version` | Once per version (`V1..VN`) to plan architecture diagrams and atomic tickets |
| **Build Loop** | `/build-ticket` | Once per ticket in a **fresh chat** to build, test, and pass Mastery Check |
| **Build Loop** | `/debug-coach` | Whenever an error, failing test, or unexpected bug appears |
| **Build Loop** | `/ship-version` | Once all tickets for Version `N` are done to audit, map, snapshot, and tag |
| **Support & Clarity** | `/setup-env` | Model-invoked (or typed directly) when missing `.env` keys or CI secrets block work |
| **Support & Clarity** | `/ask-adil` | Anytime you feel stuck on what command or chat action comes next |
| **Support & Clarity** | `/simplify` | Immediately when an explanation feels too technical or jargon-heavy |
| **Support & Clarity** | `/code-walkthrough` | Anytime you want a read-only, line-by-line tour of a file or flow |

**Completion criterion:** The relevant skill(s) for the student's situation are identified from the manifest.

## Step 2: Inspect Target Skill & Chat Hygiene Rules

1. Before explaining what a specific skill does or whether a step can be skipped, read that skill's `SKILL.md` on disk first.
2. When the student asks whether to continue here, open a new chat, compact, or pause, load `references/chat-hygiene.md` and apply its ordered decision tree.

**Completion criterion:** Relevant target `SKILL.md` and/or `references/chat-hygiene.md` rules are verified from disk.

## Step 3: Route & Stop

Name the single exact next command for the student to type (for example `/build-ticket 02` or `/debug-coach`) with a 1-sentence reason, then **stop** without auto-running that workflow.

**Completion criterion:** Exact next command is presented and execution stops for the student to invoke it.
