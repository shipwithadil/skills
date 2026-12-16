---
name: setup-env
description: "Generate an interactive bash wizard for missing .env or .env.local keys, OAuth or API credentials, and GitHub Actions secrets instead of asking for secrets in chat."
argument-hint: "[target-env-or-ci]"
---

# Setup Env

Keep student API keys, OAuth secrets, and tokens completely out of AI chat by generating a repeatable, terminal-only setup wizard (`scripts/setup-env.sh`).

## Step 1: Scan Repository Credential Requirements (Before Asking)

Inspect disk files before asking the student anything:
1. `.env.example`, `.env*` (read key names only; mask any existing values as `<REDACTED_PLACEHOLDER>`).
2. `README.md`, framework configs (`next.config.*`, `vite.config.*`, `drizzle.config.*`, etc.), and `docs/context/architecture.md` if present.
3. `.github/workflows/*` — collect every `secrets.<NAME>` and `vars.<NAME>` reference.

Classify each required variable by: (a) where the student obtains it, (b) destination (`.env.local`, GitHub secret/var, or both), and (c) visibility (`secret` vs `public`).

**Completion criterion:** Complete variable inventory with sources, destinations, and secret/public flags is built from disk.

## Step 2: Confirm Ordered Stages With Student

Show the student the ordered list of wizard stages and the variable(s) each stage configures, then confirm destinations (`.env.local` vs GitHub Actions) before writing the script.

**Completion criterion:** Student confirms the stage list and target destinations.

## Step 3: Generate `scripts/setup-env.sh`

1. Copy `templates/setup-env.template.sh` to `scripts/setup-env.sh`.
2. Edit **only below the `# STAGES` marker**:
   - Set `TOTAL_STAGES` to the exact number of `stage` calls.
   - Author one focused `stage` per manual step inside `run_wizard()`, using `banner`, `stage`, `say`, `step`, `open_url`, `ask`, `ask_secret`, `write_env`, `set_secret`, `set_var`, `confirm`, and `finish`.
   - Use `ask_secret` for every credential/token and `open_url` before asking the student to copy from a dashboard.

**Completion criterion:** `scripts/setup-env.sh` is written with library code above `# STAGES` untouched and all confirmed stages implemented.

## Step 4: Static Verify & Terminal Hand-Off

1. Run `bash -n scripts/setup-env.sh` and `chmod +x scripts/setup-env.sh` (verify `.gitignore` ignores `.env.local` / `.env*`).
   - **Windows note:** Without WSL, run `bash -n` and `scripts/setup-env.sh` via Git Bash (`"C:\Program Files\Git\bin\bash.exe"` or the Git Bash terminal).
2. Never run the wizard end-to-end inside the agent session; instruct the student to run `./scripts/setup-env.sh` directly in their own terminal so secrets never enter chat.

**Completion criterion:** `bash -n` exits `0`, script is executable, and terminal run instruction is given to the student.
