---
name: setup-env
description: "Generate an interactive bash wizard and complete beginner walkthrough for missing .env or .env.local keys, OAuth or API credentials, and GitHub Actions secrets instead of asking for secrets in chat."
argument-hint: "[target-env-or-ci]"
---

# Setup Env

Keep student API keys, OAuth secrets, and tokens strictly local and out of AI chat. Deliver one complete, plain-English beginner walkthrough plus a repeatable terminal-only setup wizard (`scripts/setup-env.sh`) so a first-time user finishes `.env.local` in one pass with zero guesswork.

> **Core Security Rule:** Secrets must **never** be pasted into AI chat, never printed or logged (only `SET (len N)` / `MISSING`), and `.env*` must stay gitignored (except `.env.example`). Remind users to delete any downloaded provider credentials file (such as `atlas-credentials.env`) after copying the needed key.

## Step 1: Scan Repository Credential Requirements (Before Asking)

Inspect disk files before asking the user anything:
1. `.env.example`, `.env*` — read **key names only**; mask any existing values as `<REDACTED_PLACEHOLDER>`.
2. `README.md`, framework configs (`next.config.*`, `vite.config.*`, `drizzle.config.*`, etc.), and `docs/context/architecture.md` if present.
3. Database / auth files (e.g. `mongoose`, `mongodb`, `better-auth`, `next-auth`, `prisma`, `drizzle`) to spot MongoDB or auto-generatable local secret keys.
4. `.github/workflows/*` — collect every `secrets.<NAME>` and `vars.<NAME>` reference.
5. `.gitignore` — verify `.env.local` / `.env*` is ignored (while `.env.example` remains tracked).

Classify each required variable by:
- **(a) Source:** where the user obtains it (or `local auto-generate` for signing secrets like `BETTER_AUTH_SECRET`).
- **(b) Destination:** `.env.local`, GitHub secret/var, or both.
- **(c) Visibility:** `secret` vs `public`.
- **(d) Plain-English `Why`:** one short sentence explaining what breaks without it or why the recommended setting matters.

**Completion criterion:** Complete variable inventory with sources, destinations, secret/public flags, `Why` one-liners, and `.gitignore` status is verified from disk.

## Step 2: Print the Complete Beginner Walkthrough (Before Running Anything)

Before telling the user to run a script or edit `.env.local`, print **one complete, self-contained, plain-English guide** tailored to the project's exact keys covering all four items below:

### A. Choose Your Setup Method (Present Both Clearly)
- **Option A (Recommended / Easiest for Beginners — Pre-Filled `.env.local` in Editor):**
  - Explain that the agent can safely pre-create or update `.env.local` with all **non-secret defaults** (e.g., `http://localhost:3000`) **and** auto-generate local random secrets (such as `BETTER_AUTH_SECRET`) using a local Node command (`node -e "console.log(require('crypto').randomBytes(32).toString('base64url'))"`) written directly into `.env.local` **without ever printing the secret to chat** — leaving **only** external cloud keys (like `MONGODB_URI=`) blank for the user to paste directly into `.env.local` in their editor.
  - Also print a copy-pasteable `KEY='value'` reference matching `.env.example` (no real secrets), marking which lines are pre-filled/auto-generated locally and which come from a dashboard.
  - **Downloaded provider `.env` file warning:** If a provider offers a downloadable credentials file (like MongoDB Atlas's `atlas-credentials.env`), tell the user downloading it avoids typos, **but copy ONLY the single target line (`MONGODB_URI`) into `.env.local`** — **never** overwrite `.env.local` (or you will lose other keys like `BETTER_AUTH_SECRET` / `BETTER_AUTH_URL`). Remind them to delete the downloaded credentials file afterward.
- **Option B (Interactive Terminal Wizard — `scripts/setup-env.sh`):**
  - Windows PowerShell (uses Git Bash directly):
    ```powershell
    & "C:\Program Files\Git\bin\bash.exe" scripts/setup-env.sh
    ```
  - macOS / Linux / Git Bash:
    ```bash
    ./scripts/setup-env.sh
    ```
  - **Always include the Hidden-Input Warning below right before telling the user to run Option B.**

### B. Hidden / Silent Input Explanation (Include Whenever Any Secret Is Requested)
State this verbatim (or with equivalent clarity) *before* any secret prompt:
> *"When you paste or type your secret, nothing will appear on screen and the cursor will not move. That is intentional security behavior — it IS being captured."*
> - **Windows paste shortcuts:** **Right-click -> Paste** (most reliable), **`Shift+Insert`**, or **`Ctrl+V`**.
> - Press **`Enter`** even though the line looks blank.

### C. Pre-Answer Every Optional / Confusing Provider Screen
Never leave optional checkboxes, tags, or temporary access prompts unexplained — answer them in advance so the user never stops to ask *"should I skip this?"* or *"should I check this?"*.

For **MongoDB Atlas** (include verbatim whenever the project uses MongoDB):
1. **Project Tags (optional):** **Skip and click Next.**
2. **Create Cluster:** Pick **M0 Free**, leave all other defaults as-is, and click **Create Deployment**.
3. **Database User:** Choose a **letters-and-numbers-only password** (no symbols). *Why:* special characters like `@ : / ? # %` break connection URLs unless URL-encoded.
4. **Network Access / IP Access List:** Leave any auto-created IP row alone. Click **+ Add IP Address**, enter `0.0.0.0/0`, leave the **6-hour temporary checkbox unchecked**, leave **comment** empty (optional), click **Confirm**, and wait until the status turns green (**Active**). *Why:* home, campus, and café IP addresses change frequently during local dev, and letting `0.0.0.0/0` stay Active avoids sudden connection blocks.
5. **Downloading `.env` vs. copying the URL:** Downloading `atlas-credentials.env` is safe as a reference to avoid typos, but copy **only** the `MONGODB_URI` value into `.env.local` so you do not overwrite other keys such as `BETTER_AUTH_SECRET` or `BETTER_AUTH_URL`. Delete the downloaded file when done.
6. **Connect -> Drivers:**
   - **Show password:** optional convenience (saves you from manually replacing `<db_password>`).
   - **Add a database name before `?`:** insert your database name right before `?` (e.g., `/next-offer?retryWrites=true...`) so collections do not land in the default `test` database.
   - **Legacy SRV string:** start **unchecked**, **or check it** (`mongodb://...`) immediately if you hit `querySrv ENOTFOUND`. *Why:* some home routers, ISPs, and campus networks block `SRV` DNS lookups.

For **any other cloud provider** the repo requires (e.g., Auth/OAuth, Resend, Stripe, S3/R2, Clerk, Supabase): apply the same pattern — list every optional/confusing screen in click order, specify what to leave default or skip, explain `Why` in one sentence, and flag any key that can be generated locally instead of fetched.

For **locally generated signing secrets** (e.g., `BETTER_AUTH_SECRET`, `NEXTAUTH_SECRET`): explain *why* they should be generated locally (unique high-entropy random value, zero dashboard signup, never reused across projects, URL-safe with `base64url`) and give the one-line command:
```bash
node -e "console.log(require('crypto').randomBytes(32).toString('base64url'))"
```
*(When the user picks Option A, run this inside a script that writes directly into `.env.local` and prints only `KEY: SET (len N)` — never printing the generated value to chat.)*

### D. Confirm Target Destinations
Ask the user to confirm the ordered list of stages and destinations (`.env.local` vs GitHub Actions) before generating `scripts/setup-env.sh`. (If the user chooses Option A and only needs `.env.local`, they can finish immediately and jump straight to Step 5.)

**Completion criterion:** One complete beginner walkthrough covering Option A, Option B (with the Windows PowerShell Git Bash command), hidden-input instructions, every optional provider screen answered in advance, and `Why` one-liners is printed; user confirms stages/destinations if generating the wizard.

## Step 3: Generate `scripts/setup-env.sh`

1. Copy `templates/setup-env.template.sh` to `scripts/setup-env.sh` (preserve LF line endings and pure ASCII characters).
2. Edit **only below the `# STAGES` marker**:
   - Set `TOTAL_STAGES` to the exact number of `stage` calls.
   - Author one focused `stage` per credential/group inside `run_wizard()`.
   - Include a plain-English `why "..."` one-liner in every stage.
   - Call `open_url` before asking the user to copy from a dashboard.
   - Use these built-in library helpers (do **not** hand-edit above `# STAGES`):
     - Display: `banner`, `stage`, `say`, `step`, `why`, `note`, `warn`, `open_url`, `pause`, `confirm`, `finish`
     - Prompts & validation:
       - `ask <VAR> <PROMPT> [VALIDATOR_FN]` — visible input for public/non-secret values (keeps existing on Enter).
       - `ask_secret <VAR> <PROMPT> [VALIDATOR_FN]` — hidden input (`read -rs`), prints hidden-input + Windows paste note automatically, rejects empty input when unset, strips CR (`\r`), and loops until valid (never echoes the value).
       - `ask_or_import_secret <VAR> <PROMPT> [VALIDATOR_FN] [FILE_HINT] [SOURCE_KEY]` — asks whether the user downloaded a credentials file (like `atlas-credentials.env`); imports **only** the target key safely with zero stdout echo, reminds them to delete the file, or falls back to `ask_secret`.
       - Built-in validators: `validate_non_empty`, `validate_mongo_uri` (also warns without blocking if no database name is set before `?`), `validate_url`, `validate_regex <VALUE> <REGEX> <HINT>` (wrap `validate_regex` in a tiny project-specific function when needed).
     - Local generation: `generate_secret` — creates a 32-byte `base64url` random secret using Node's `crypto.randomBytes(32).toString('base64url')` (with `openssl` and `python3` fallbacks) without printing it.
     - Persistence:
       - `write_env <KEY> <VALUE> [STATUS_NOTE]` — writes safely to `$ENV_FILE` (`umask 077` on create), prints `[OK] saved KEY -> .env.local (format looks valid, length N)` with zero secret value echoed.
       - `set_secret <NAME> <VALUE>` / `set_var <NAME> <VALUE>` — pushes to GitHub Actions via `gh` when authenticated, otherwise records manual follow-up command.
       - `finish` — prints summary, runs `verify_env_file` (prints ONLY `KEY: SET (len N)` or `KEY: MISSING` for `.env.example` keys and written keys), and reminds the user to delete any downloaded credentials file.
   - For **MongoDB URI** stages, use `ask_or_import_secret MONGODB_URI "Paste MONGODB_URI:" validate_mongo_uri "atlas-credentials.env"` followed by `write_env MONGODB_URI "$MONGODB_URI"`.
   - For **local auth secrets** (like `BETTER_AUTH_SECRET`), keep an existing saved value if present or generate one silently with `generate_secret` and save with `write_env`.

**Completion criterion:** `scripts/setup-env.sh` is written with library code above `# STAGES` untouched, all confirmed stages implemented with `why` lines and validators, and pure ASCII + LF line endings preserved.

## Step 4: Static Verify & Terminal Hand-Off

1. Verify syntax and permissions:
   - macOS / Linux / Git Bash (one command per line):
     ```bash
     bash -n scripts/setup-env.sh
     chmod +x scripts/setup-env.sh
     ```
   - Windows PowerShell:
     ```powershell
     & "C:\Program Files\Git\bin\bash.exe" -n scripts/setup-env.sh
     ```
2. Verify `.env.local` is ignored by Git:
   ```bash
   git check-ignore -v .env.local
   ```
3. Do **not** run the wizard end-to-end inside the agent session. Hand off to the user's own terminal with the exact command for their OS (include the PowerShell Git Bash command on Windows) so secrets never enter chat.

**Completion criterion:** `bash -n` exits `0`, script is executable (on POSIX), `.env.local` is confirmed gitignored, and exact terminal run instructions are handed to the user.

## Step 5: Safe Post-Setup Smoke Tests (Zero Secrets Printed)

Share these copy-pasteable verification checks tailored to the project's actual keys — **one command per line, never chain with `&&` or `;`** so failures stay visible in PowerShell (note that `scripts/setup-env.sh` already prints the key-presence summary inside `finish()`):

### 1. Confirm Every Required Key Is Set (Prints Lengths Only, Never Values)
Works identically in PowerShell, cmd, Git Bash, macOS, and Linux:
```bash
node -e "const fs=require('fs');const q=s=>(s.length>=2&&s[0]===s[s.length-1]&&(s.charCodeAt(0)===34||s.charCodeAt(0)===39))?s.slice(1,-1):s;const parse=p=>fs.existsSync(p)?Object.fromEntries(fs.readFileSync(p,'utf8').split(/\r?\n/).map(l=>l.trim()).filter(l=>l&&!l.startsWith('#')&&l.includes('=')).map(l=>{const i=l.indexOf('=');const k=l.slice(0,i).replace(/^export\s+/,'').trim();return[k,q(l.slice(i+1).trim())];})):{};const req=Object.keys(parse('.env.example'));const env=parse('.env.local');let bad=0;for(const k of req){const v=env[k]||'';if(v){console.log(k+': SET (len '+v.length+')');}else{console.log(k+': MISSING');bad++;}}process.exit(bad?1:0);"
```

### 2. Confirm `.env.local` Is Gitignored
```bash
git check-ignore -v .env.local
```
Expected: output referencing `.gitignore` (never commit `.env.local`).

### 3. MongoDB Atlas Connectivity Check (Include Only for MongoDB Projects)
Prints **only** `CONNECTED OK` or the plain-English fix for the 3 common Atlas errors — never the URI or password:
```bash
node -e "const fs=require('fs');const q=s=>(s.length>=2&&s[0]===s[s.length-1]&&(s.charCodeAt(0)===34||s.charCodeAt(0)===39))?s.slice(1,-1):s;const line=fs.readFileSync('.env.local','utf8').split(/\r?\n/).find(l=>/^(export\s+)?MONGODB_URI=/.test(l))||'';const uri=q(line.slice(line.indexOf('=')+1).trim());const {MongoClient}=require('mongodb');if(!/^mongodb(\+srv)?:\/\//.test(uri)){console.log('ERROR: Invalid scheme -> You likely pasted just the password or a web URL instead of the full mongodb+srv:// or mongodb:// URI.');process.exit(1);}const c=new MongoClient(uri,{serverSelectionTimeoutMS:8000});c.connect().then(()=>c.db().admin().ping()).then(()=>{console.log('CONNECTED OK');return c.close();}).catch(e=>{const m=String(e&&e.message||e);if(/querySrv|ENOTFOUND/i.test(m)){console.log('ERROR: querySrv ENOTFOUND -> Your router/ISP/campus DNS blocked SRV lookup. In Atlas Connect -> Drivers, check Legacy SRV string and copy the mongodb://... URI.');}else if(/bad auth|Authentication failed/i.test(m)){console.log('ERROR: bad auth -> Password mismatch or unencoded special character (@ : / ? # %). Reset the DB user password to letters and numbers only.');}else if(/Invalid scheme/i.test(m)){console.log('ERROR: Invalid scheme -> Copy the full mongodb+srv:// or mongodb:// URI, not just the password.');}else{console.log('ERROR: '+m.replace(/mongodb(\+srv)?:\/\/\S+/gi,'<REDACTED_URI>'));}process.exit(1);});"
```
*(If the project uses `mongoose` without a direct `mongodb` dependency, swap `require('mongodb')` for `require('mongoose')` and call `mongoose.connect(uri, { serverSelectionTimeoutMS: 8000 })` then `mongoose.disconnect()`.)*

### 4. Cleanup
Delete any downloaded credentials file (such as `atlas-credentials.env`) from Downloads or the repo folder once all checks pass.

**Completion criterion:** Verification commands (tailored to the project's keys and DB stack) and cleanup reminder are provided, printing zero secret values.
