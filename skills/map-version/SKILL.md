---
name: map-version
description: "Plan a guidebook version into a visual architecture map and dependency-ordered atomic tickets."
argument-hint: "<version-number-or-guidebook-path> [--prototype]"
disable-model-invocation: true
---

# Map Version

Turn one version guidebook (`guidebooks/v<N>-<slug>.md`) into a visual architecture plan and dependency-ordered atomic tickets after explicit student confirmation.

## Step 1: Verify Precondition & Ingest Context

1. Check that `docs/agents/tracker.md` exists on disk. If missing, stop immediately and tell the student to run `/init-guidebook` first.
2. Read `docs/agents/tracker.md`, `docs/agents/mentor-protocol.md`, `AGENTS.md`, `docs/context/project-overview.md`, `docs/context/architecture.md`, and the target `guidebooks/v<N>-<slug>.md`.
3. Work on the active branch; create a throwaway prototype branch only if `--prototype` was explicitly passed.

**Completion criterion:** `docs/agents/tracker.md` is verified present and all context/guidebook files are loaded from disk.

## Step 2: Big-Picture Teaching Briefing & Planned Visual Map

1. Deliver a **3–5 sentence plain-English summary** of what Version `N` adds on top of `V1..V{N-1}`.
2. Load `references/visual-map-template.md` and write the planned map to `docs/maps/v<N>-architecture.md` (marked `Status: Planned`) containing three Mermaid diagrams: System Architecture, Ticket Dependency DAG, and Primary Request Flow.
3. Explain in plain English why the ticket sequence (`Config/Deps -> Schema/Auth -> Backend -> UI Shell -> Frontend Wiring -> Verification`) prevents broken dependencies.

**Completion criterion:** Briefing is presented to the student and `docs/maps/v<N>-architecture.md` is saved on disk.

## Step 3: Hard Student Pause Gate

Ask the student if they have any questions about the architecture, diagram, or ticket order, and wait for their explicit **`CREATE TICKETS`** confirmation before creating any issue or ticket file.

**Completion criterion:** Student explicitly confirms `CREATE TICKETS`.

## Step 4: Publish Atomic Tickets (Blockers First)

1. Follow `docs/agents/tracker.md` to create the Version `N` parent item and every atomic ticket in strict topological order (blocking tickets created first).
2. Stamp every ticket with:
   - `REQUIRED VISUAL ASSET: <filename>.png` (or `None` for non-UI tickets)
   - `CREATE`, `SURGICAL EDIT`, and `DO NOT TOUCH` file boundaries
   - Context7 MCP targets
   - `What You Will See When Done (Demo)` — one student-observable check
3. Update `docs/context/progress-tracker.md` with the Version `N` ticket roster.

**Completion criterion:** Parent item and all atomic tickets are persisted in the tracker with dependencies, file boundaries, visual asset tags, and demo lines.

## Step 5: Fresh-Chat Build Checklist

Print a numbered build checklist of the created tickets in dependency order and instruct the student to open a **fresh chat** for each ticket and run `/build-ticket <first-ticket-target>`.

**Completion criterion:** Numbered fresh-chat `/build-ticket` checklist is shown to the student.
