# Chat Hygiene Decision Tree

Evaluate these four options in exact order from top to bottom:

## 1. Stay in Current Chat
Choose this when:
- You are still working inside the **same ticket** (`/build-ticket`) or **same bug** (`/debug-coach`, fewer than 2 failed fix attempts).
- You only need `/simplify` or `/code-walkthrough` on code just discussed.

## 2. Open a Fresh Chat
Choose this when:
- You are starting a **new ticket** (always 1 fresh chat per `/build-ticket`).
- You are starting a **new version** (`/map-version` or `/ship-version`).
- `/debug-coach` hit the **2-Strike Circuit Breaker** and emitted a Triage Packet (paste the packet into the fresh chat).
- Context feels noisy or responses are repeating earlier mistakes.

## 3. Compact With a Steering Instruction
Choose this only when a single ticket session grew very long and you cannot switch chats mid-ticket. Tell the compaction summary to preserve:
- Exact ticket ID and title
- Exact modified file paths and boundaries
- Latest passing/failing command output and remaining acceptance criteria

## 4. Pause & Save Context
Choose this when you are blocked on external API keys, missing `docs/designs/*.png` mockups, or taking a break:
- Note current state in `docs/context/progress-tracker.md` (or run `/setup-env` later when ready).
- Resume cleanly in a fresh chat using `/build-ticket <id>` or `/ask-adil`.
