# Single-Pass Two-Axis Shipping Audit

Run this audit across two separate, unmerged axes against the Version `N` diff before shipping. Enforce a strict **Loop Cap**: at most **1 audit pass + 1 targeted fix pass** (re-run automated checks after fixes; never loop audits indefinitely).

---

## Axis 1: Standards, Security & Visual Lock

- **AGENTS.md Invariants:** File boundaries respected, zero destructive Git/DB commands, zero leftover `[DEBUG-xxxx]` probes.
- **Auth & Ownership Checks:** Every protected route, server action, or mutation verifies session identity and resource ownership (no IDOR or unauthenticated writes).
- **Zero Leaked Secrets (Zero Secret Access):** Do **not** read `.env.local` or load live credential values into context. Instead, confirm `.env.local` / `.env*` (except `.env.example`) do **not** appear in `git status` or `git diff --name-only`, verify `git check-ignore -v .env.local` matches `.gitignore`, confirm `.env.example` contains placeholder values only, and ask the student to verify no real API keys or tokens were hardcoded (advise rotating immediately if a leak is suspected).
- **Visual Lock Fidelity:** UI matches `docs/designs/*.png` references and `docs/context/ui-context.md` tokens, including loading, empty, and error states.

---

## Axis 2: Guidebook Spec & Cumulative Regression (`V1..V{N}`)

- **Guidebook Coverage:** Every feature, route, schema change, and acceptance criterion in `guidebooks/v<N>-*.md` works end-to-end.
- **Cumulative Manual Regression Checklist (3–5 Items):** Present 3–5 concrete browser/CLI smoke checks spanning `V1..V{N}` (for example: sign-in/session -> core `V1` workflow -> new `V<N>` primary flow -> error/boundary check) and verify with the student.

---

## Automated Verification Gate

Run the project scripts from `package.json` and confirm **exit code 0** for every check:

1. `lint`
2. `typecheck`
3. `build`
