# Visual Map Template (`docs/maps/v<N>-architecture.md`)

Use this structure when writing `docs/maps/v<N>-architecture.md` during `/map-version` (with `Status: Planned`) and when updating it from disk truth during `/ship-version` (with `Status: Shipped`).

```markdown
# Version <N> Architecture Map: <Version Title>

- **Status:** Planned | Shipped
- **Guidebook:** `guidebooks/v<N>-<slug>.md`
- **Builds On:** `V1..V{N-1}`

---

## 1. System Architecture (Highlighting Version <N> Additions)

```mermaid
flowchart LR
  subgraph Existing["Existing Foundation (V1..V{N-1})"]
    UI["UI Pages / Components"]
    API["API / Server Routes"]
    DB["Database / Storage"]
  end

  subgraph NewV["Added in Version <N>"]
    NewUI["<New UI Module>"]
    NewLogic["<New Service / Endpoint>"]
    NewStore["<New Table / State>"]
  end

  UI --> API --> DB
  NewUI --> NewLogic --> NewStore
  NewUI -.-> UI
  NewLogic -.-> DB
```

---

## 2. Ticket Dependency DAG (Build Order)

```mermaid
flowchart TD
  T01["01: <Config / Deps>"] --> T02["02: <Schema / Auth>"]
  T02 --> T03["03: <Backend / API>"]
  T03 --> T04["04: <UI Shell>"]
  T04 --> T05["05: <Frontend Wiring>"]
  T05 --> T06["06: <Verification>"]
```

---

## 3. Primary Request Flow

```mermaid
sequenceDiagram
  actor Student as User
  participant UI as UI Component
  participant API as Server / Handler
  participant Store as Database / State

  Student->>UI: Trigger <primary Version N action>
  UI->>API: Send <validated payload>
  API->>Store: Read / write <record>
  Store-->>API: Return <result>
  API-->>UI: Return <response>
  UI-->>Student: Render <updated state>
```

---

## 4. Legend & Boundaries
- Solid arrows: direct runtime calls or hard ticket dependencies.
- Dashed arrows: integration points with earlier `V1..V{N-1}` modules.
```
