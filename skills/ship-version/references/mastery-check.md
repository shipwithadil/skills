# Cumulative Mastery Check (Version `<N>`)

Follow the Yes/No Self-Assessment Gate, 3 recovery pathways, and `docs/context/learning-log.md` table schema in `docs/agents/mentor-protocol.md` (single source of truth).

## 1. Resurface `needs-review` Items First

Read `docs/context/learning-log.md` and collect every Version `<N>` row marked `needs-review`. Include at least one targeted follow-up question for each resurfaced topic before asking cumulative questions.

## 2. Cumulative Question Stems (Ask 3–4 Total, Grounded in Disk Code)

Reference actual Version `<N>` files, routes, functions, and `V1..V{N-1}` integration points:

1. **Cross-Version Integration:**
   - *"Trace how `<new V<N> UI/trigger>` talks to `<V1..V{N-1} module or store>` and what breaks if `<middleware/schema field>` is missing."*
2. **Security & Boundary Guard:**
   - *"In `<file>`, how do we prevent an unauthorized user or invalid payload from reaching `<mutation/query>`?"*
3. **Resurfaced `needs-review` Check (if any):**
   - *"Earlier `<concept>` was marked `needs-review` on ticket `<ID>`—in your own words, what role does `<function/file>` play now that the whole version is wired together?"*
4. **Architecture Transfer:**
   - *"If Version `<N+1>` needed to add `<realistic extension>`, which layer in `docs/maps/v<N>-architecture.md` would change first and why?"*

## 3. Update Log Before Snapshot

Update any resolved `needs-review` items and append the Version `<N>` cumulative Mastery Check summary row in `docs/context/learning-log.md` **before** generating `docs/state/v<N>-reality.md`.
