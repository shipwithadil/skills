---
name: setup-env
description: "Deliver a beginner-friendly, human-executed guide for configuring .env.example, .env.local, OAuth/API credentials, and GitHub Actions secrets with zero AI access to secret values."
argument-hint: "[target-env-or-ci]"
disable-model-invocation: true
---

# Setup Env

Keep student API keys, OAuth secrets, and tokens strictly local and completely out of AI chat and agent context. Deliver one complete, plain-English, **human-executed** walkthrough so a first-time user finishes `.env.local` safely in one pass with zero guesswork.

> **Zero-Secret-Access Rule (Strict):** The AI agent must **never** read, open, parse, create, modify, or run scripts against `.env.local`, `.env`, or any downloaded credentials file (such as `atlas-credentials.env`). Secrets must **never** be pasted into AI chat or logged anywhere. The agent may **only** read/update `.env.example` (with safe placeholder values like `<YOUR_MONGODB_URI>`) and verify `.gitignore` excludes `.env*` while keeping `!.env.example`.

## Step 1: Inspect Non-Secret Repository Requirements

Inspect **only non-secret** files on disk before answering:
1. `.env.example` — collect required placeholder key names (never open `.env`, `.env.local`, or any other `.env*` file).
2. `README.md`, framework configs (`next.config.*`, `vite.config.*`, `drizzle.config.*`, etc.), and `docs/context/architecture.md` if present.
3. Database / auth source imports (e.g. `mongoose`, `mongodb`, `better-auth`, `next-auth`, `prisma`, `drizzle`) to spot MongoDB or locally generated random signing keys.
4. `.github/workflows/*` — collect referenced `secrets.<NAME>` and `vars.<NAME>` **names only** (for manual human setup in GitHub's web UI).
5. `.gitignore` and `git check-ignore -v .env.local` — verify `.env.local` / `.env*` is ignored while `.env.example` stays tracked.

If `.env.example` is missing or incomplete, ask the user for confirmation before updating `.env.example` with **placeholder-only** entries (e.g., `MONGODB_URI=<YOUR_MONGODB_URI>`). Never touch `.env.local`.

Classify each required variable by:
- **(a) Source:** where the user obtains it (or `human generates locally` for signing secrets like `BETTER_AUTH_SECRET`).
- **(b) Destination:** `.env.local` (human-edited), GitHub Actions web UI, or both.
- **(c) Visibility:** `secret` vs `public`.
- **(d) Plain-English `Why`:** one short sentence explaining what breaks without it or why the recommended setting matters.

**Completion criterion:** Variable inventory (from non-secret files only), sources, destinations, secret/public flags, `Why` one-liners, and `.gitignore` status are verified.

## Step 2: Deliver the Complete Human-Executed Walkthrough

Print **one complete, self-contained, plain-English guide** tailored to the project's exact keys covering all sections below. Every step that touches a real credential is performed **directly by the human** in their own editor, terminal, or browser.

### A. Create and Edit `.env.local` Yourself (In Your Editor)
1. Copy `.env.example` to a new file named `.env.local` in your project root using your code editor or file explorer (or run `cp .env.example .env.local` in macOS/Linux/Git Bash, or `Copy-Item .env.example .env.local` in PowerShell).
2. Open `.env.local` in your editor and replace each placeholder with your real value locally. **Never paste real values into AI chat.**
3. Include a copy-pasteable placeholder template matching `.env.example` (no real secrets), marking which keys are non-secret defaults (e.g., `http://localhost:3000`), which are generated locally, and which come from a provider dashboard.
4. **Downloaded provider `.env` file warning:** If a provider offers a downloadable credentials file (such as MongoDB Atlas's `atlas-credentials.env`), download it only as a copy reference to avoid typos — open it in your editor and copy **only the single target line (`MONGODB_URI`)** into `.env.local`. **Never** overwrite `.env.local` (or you will lose other keys like `BETTER_AUTH_SECRET` / `BETTER_AUTH_URL`). **Delete** the downloaded credentials file from your Downloads/project folder once you finish.

### B. Pre-Answer Every Optional / Confusing Provider Screen
Never leave optional checkboxes, tags, or access prompts unexplained — answer them in advance so beginners never stall.

For **MongoDB Atlas** (include whenever the project uses MongoDB):
1. **Project Tags (optional):** **Skip and click Next.**
2. **Create Cluster:** Pick **M0 Free**, leave all other defaults as-is, and click **Create Deployment**.
3. **Database User:** Choose a **letters-and-numbers-only password** (no symbols). *Why:* special characters like `@ : / ? # %` break connection URLs unless URL-encoded.
4. **Network Access / IP Access List:** Click **Add My Current IP Address** (the safest default — it restricts database access to your current machine). Wait until the status turns green (**Active**). *If you switch Wi-Fi, campus, or café networks and lose access:* return to Network Access and click **Add Current IP Address** again — or add a **temporary 6-hour entry** only for the current study session and delete it afterward. **Avoid** leaving `0.0.0.0/0` permanently enabled on any database containing real or shared data.
5. **Downloading `.env` vs. copying the URL:** Downloading `atlas-credentials.env` is safe only as a temporary reference to avoid typos — copy **only** the `MONGODB_URI` value into your `.env.local` in your editor so other keys remain intact, then delete the downloaded file.
6. **Connect -> Drivers:**
   - **Show password:** optional convenience (saves manually replacing `<db_password>`).
   - **Add a database name before `?`:** insert your app database name right before `?` (e.g., `/<app-slug>?retryWrites=true...`) so collections do not land in the default `test` database.
   - **Legacy SRV string:** start **unchecked**; check it (`mongodb://...`) if you hit `querySrv ENOTFOUND`. *Why:* some home routers, ISPs, and campus networks block `SRV` DNS lookups.

For **any other cloud provider** the repo requires (e.g., Auth/OAuth, Resend, Stripe, S3/R2, Clerk, Supabase): list every optional/confusing screen in click order, state what to leave default or skip, and explain `Why` in one plain-English sentence.

### C. Generate Local Signing Secrets (Human Runs in Own Terminal)
For locally generated signing secrets (e.g., `BETTER_AUTH_SECRET`, `NEXTAUTH_SECRET`), explain *why* they should be generated locally (unique high-entropy random value, zero dashboard signup, never reused across projects, URL-safe `base64url`). Instruct the user to run this command **in their own terminal** and paste the output directly into `.env.local` in their editor — **never** into AI chat:
```bash
node -e "console.log(require('crypto').randomBytes(32).toString('base64url'))"
```

### D. GitHub Actions Secrets & Variables (Manual Browser Setup)
If `.github/workflows/*` references `secrets.<NAME>` or `vars.<NAME>`, list the exact names and instruct the user to add them manually in the browser (do **not** run automated CLI secret uploads):
1. Open the repository on GitHub -> **Settings** -> **Secrets and variables** -> **Actions**.
2. Add each secret under the **Secrets** tab (**New repository secret**) and each non-secret value under the **Variables** tab (**New repository variable**).

**Completion criterion:** One complete, human-executed beginner walkthrough tailored to the repo's exact keys (with zero agent access to `.env.local` and zero CLI secret uploads) is printed.

## Step 3: Safe Human-Run Verification & Troubleshooting

Share these non-secret checks — **one command per line** (never chain with `&&` or `;` in PowerShell so errors stay visible):

### 1. Confirm `.env.local` Is Gitignored
```bash
git check-ignore -v .env.local
```
Expected: output pointing to `.gitignore` (confirm `.env.local` is never committed).

### 2. Confirm Every Key Is Filled (By You, In Your Editor)
Compare your `.env.local` side-by-side against `.env.example` in your editor and confirm every required key has a real value (no `<YOUR_...>` placeholders left behind). Simply reply **"env ready"** — **do not** paste values or key lengths into chat.

### 3. Verify Connectivity via the App's Normal Dev or Build Check
Run your app's standard startup command in your own terminal:
```bash
npm run dev
```
*(Or `npm run build` for build-time env validation.)*

If a **MongoDB** connection fails at runtime, share **only the redacted error type** (never the URI or password) and apply the matching fix:
- **`querySrv ENOTFOUND`:** Your router/ISP/campus DNS blocked SRV lookup. In Atlas **Connect -> Drivers**, enable **Legacy SRV string** and copy the `mongodb://...` URI into `.env.local`.
- **`bad auth` / `Authentication failed`:** Password mismatch or unencoded special characters (`@ : / ? # %`). Reset the database user password in Atlas to **letters and numbers only**, then update `.env.local`.
- **Invalid scheme (`mongodb://` / `mongodb+srv://` missing):** You pasted only the password or a web URL instead of the full connection string from Atlas **Connect -> Drivers**.
- **Timeout / `ServerSelectionError`:** Your current IP changed or is not yet **Active** in Atlas **Network Access**. Click **Add Current IP Address** and wait until status turns green (**Active**).

### 4. Cleanup
Delete any downloaded credentials file (such as `atlas-credentials.env`) from your Downloads or project folder once the app runs cleanly.

**Completion criterion:** `.env.local` is confirmed gitignored, the user confirms keys are filled locally and cleanup is complete, and zero secret values entered AI context.
