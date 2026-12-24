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

## Step 2: Enforce Atomicity, Study Guide Orientation & Planned Visual Map

1. **Enforce 1–3 File Cap:** Before presenting the orientation or finalizing tickets, count `CREATE + SURGICAL EDIT` files for every planned ticket (excluding auto-generated lockfiles and CLI-installed shadcn primitives). Automatically split any 4+ file ticket into dependency-ordered 1–3 file tickets.
2. **Planned Visual Map:** Load `references/visual-map-template.md` and write the planned map to `docs/maps/v<N>-architecture.md` (marked `Status: Planned`) containing three Mermaid diagrams: System Architecture, Ticket Dependency DAG, and Primary Request Flow.
3. **Study Guide Orientation (Plain English, Before `CREATE TICKETS`):**
   - **What You Will Learn & Master in Version `N`:** List the key architectural and coding concepts the student will learn in this version and *why* they matter in real-world apps.
   - **How Everything Connects:** Explain in plain English how Version `N` builds on `V0..V{N-1}`, how the new layers talk to each other end-to-end (paired with `docs/maps/v<N>-architecture.md`), and why the build sequence (`Config/Deps -> Schema/Auth -> Backend -> UI Shell -> Frontend Wiring -> Verification`) prevents broken dependencies.
   - **Ticket-by-Ticket Study Roadmap:** Present the planned ticket checklist displaying `(X files | Visual Gate: <filename.png or None>)` plus a crisp 1-line **What You'll Learn / How It Fits** note for every ticket (including secondary-state assets when applicable) so the student sees the full journey before building.
   - **Anti-Spoon-Feeding Invitation:** Explicitly remind the student this is an interactive study guide and invite questions about trade-offs or architecture before they reply `CREATE TICKETS`.

**Completion criterion:** All planned tickets are capped at 1–3 files, `docs/maps/v<N>-architecture.md` is saved on disk, and the 4-part Study Guide Orientation + roadmap checklist are presented.

## Step 3: Hard Student Pause Gate

Ask the student if they have any questions about the architecture, diagram, or ticket order, and wait for their explicit **`CREATE TICKETS`** confirmation before creating any issue or ticket file.

**Completion criterion:** Student explicitly confirms `CREATE TICKETS`.

## Step 4: Publish Atomic Tickets (Blockers First)

1. Follow `docs/agents/tracker.md` to create the Version `N` parent item and every atomic ticket in strict topological order (blocking tickets created first).
   - **Temp File Hygiene:** If temporary Markdown files (`v*-parent.md`, `v*-t*.md`) are created to pass `--body-file` to `gh issue create`, delete them immediately after the GitHub issues are created (or write them inside a gitignored temp folder) so the repository stays clean.
2. Stamp every ticket with:
   - `REQUIRED VISUAL ASSET: <filename>.png` copied verbatim into each UI ticket body (including secondary-state assets such as signed-in navbar dropdowns when applicable), or `None` for non-UI tickets
   - `CREATE`, `SURGICAL EDIT`, and `DO NOT TOUCH` file boundaries (strictly 1–3 `CREATE + SURGICAL EDIT` files, excluding auto-generated lockfiles and CLI-installed shadcn primitives)
   - Explicitly stated disk-verified UI primitive pattern from `docs/context/architecture.md` (for UI tickets)
   - Context7 MCP targets
   - `What You Will See When Done (Demo)` — one student-observable check
3. Update `docs/context/progress-tracker.md` with the Version `N` ticket roster.

**Completion criterion:** Parent item and all atomic tickets are persisted in the tracker with dependencies, 1–3 file boundaries, verbatim visual asset tags, UI primitive patterns, demo lines, and zero leftover temporary `--body-file` artifacts.

## Step 5: Layer-Chained Build Checklist

1. Group the created tickets in dependency order into smart **Layer-Chained Chat Batches** (2–3 directly connected tickets in the same architectural layer, max ~5 authored files per chat — e.g., Models+Types, Hooks+Actions, UI Card+Board) instead of forcing a brand-new chat for every ticket. Number every ticket in build order and instruct the student to run `/build-ticket <first-ticket-target>`.
2. Explicitly mark where to start a **FRESH chat**:
   - When crossing into a heavy new layer (e.g., Backend → Visual UI)
   - After 2–3 chained tickets in the same chat
   - After any debugging detour
   - **Always before `/ship-version <N>`**
3. Whenever GitHub Issues is the active tracker, include a crisp 1-line note explaining that the **Parent Tracking Issue** takes the first issue number (for example, `#1`), which is why the first buildable ticket (`V1-T1`) starts at the next number (for example, `#2`).

**Completion criterion:** Numbered Layer-Chained `/build-ticket` checklist with explicit fresh-chat boundaries (plus the GitHub parent issue-number note when applicable) is shown to the student.
