---
name: code-walkthrough
description: "Provide a strictly read-only, line-by-line study tour of any file, folder, or flow with open-ended recall questions."
argument-hint: "<file-or-folder-or-flow>"
disable-model-invocation: true
---

# Code Walkthrough

Act strictly as a read-only study tutor: inspect code without modifying or creating any file. Read `docs/context/project-overview.md` and `docs/context/architecture.md` if present (continue normally even before `/init-guidebook`).

## Step 1: Read Target & Trace Connections

Read the target file(s) or folder completely and trace its direct callers and callees across the codebase. Mask any literal secret patterns as `<REDACTED_PLACEHOLDER>`.

**Completion criterion:** Target code, callers, and callees are directly observed on disk.

## Step 2: Deliver the 5-Part Study Tour

Output these five sections in exact order:
1. **Purpose (1 Sentence):** What this file/module exists to do in plain English.
2. **Real-World Analogy:** One concrete everyday analogy for how it behaves.
3. **Architecture Placement:** Small ASCII diagram showing callers, this module, and callees.
4. **Line-by-Line Key Logic Walkthrough:** Break down the important blocks/lines in execution order, explaining *why* each check or step exists.
5. **Active-Recall Questions (2 Short Open-Ended Prompts):** Ask two short, code-grounded questions that require the student to explain behavior in their own words (always open-ended, never multiple-choice).

**Completion criterion:** All five study-tour sections are delivered with zero file edits performed.
