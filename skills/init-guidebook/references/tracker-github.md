# GitHub Issues Tracker Protocol

Use this protocol when the student selects GitHub Issues during `/init-guidebook`. Write a configured copy of these rules into `docs/agents/tracker.md` with `<github-owner>/<repo-name>` filled from `git remote -v` / `gh repo view`.

---

## 1. Repository Safety Gate (Mandatory Before Every Write)

Run this check before creating, editing, commenting on, or closing any issue:

```bash
gh repo view --json nameWithOwner --jq .nameWithOwner
```

Confirm the output matches `<github-owner>/<repo-name>`. Always pass `--repo <github-owner>/<repo-name>` on write commands so actions never target an upstream template or fork by mistake.

---

## 2. Parent Version Issue & Labels

Create version labels once if absent:

```bash
gh label create "version:v<N>" --repo <github-owner>/<repo-name> --description "Tickets for Version <N>" --force
```

Create the Version `<N>` parent tracking issue:

```bash
gh issue create \
  --repo <github-owner>/<repo-name> \
  --title "Version <N>: <Version Title>" \
  --label "version:v<N>" \
  --body-file /tmp/v<N>-parent.md
```

Record the returned parent issue number `<PARENT_NUM>`.

---

## 3. Creating Sub-Issues & Blockers

Check `gh --version` first, then use the highest supported tier:

### Tier 1: `gh` CLI 2.94+ Native Flags (Preferred)

Create the ticket issue and link parent/blockers:

```bash
gh issue create \
  --repo <github-owner>/<repo-name> \
  --title "<NN> - <Ticket Title>" \
  --label "version:v<N>" \
  --parent <PARENT_NUM> \
  --blocked-by <BLOCKER_NUM> \
  --body-file /tmp/ticket-<NN>.md
```

Omit `--blocked-by` when the ticket has no blockers (or repeat `--blocked-by` for multiple blockers). To link an existing issue:

```bash
gh issue edit <CHILD_NUM> --repo <github-owner>/<repo-name> --add-parent <PARENT_NUM> --add-blocked-by <BLOCKER_NUM>
```

### Tier 2: GitHub REST API Fallback (Older `gh` Versions)

If `--parent` or `--blocked-by` flags are unsupported:

```bash
# 1. Create the child issue normally and capture <CHILD_NUM>
gh issue create --repo <github-owner>/<repo-name> --title "<NN> - <Ticket Title>" --label "version:v<N>" --body-file /tmp/ticket-<NN>.md

# 2. Fetch internal numeric IDs (required by the sub_issues and dependencies endpoints)
CHILD_ID=$(gh api repos/<github-owner>/<repo-name>/issues/<CHILD_NUM> --jq .id)
BLOCKER_ID=$(gh api repos/<github-owner>/<repo-name>/issues/<BLOCKER_NUM> --jq .id)

# 3. Attach as sub-issue of <PARENT_NUM>
gh api repos/<github-owner>/<repo-name>/issues/<PARENT_NUM>/sub_issues -X POST -F sub_issue_id="$CHILD_ID"

# 4. Attach blocker dependency (repeat per blocker)
gh api repos/<github-owner>/<repo-name>/issues/<CHILD_NUM>/dependencies/blocked_by -X POST -F issue_id="$BLOCKER_ID"
```

### Tier 3: Plain-Text Fallback (If Sub-Issues/Dependencies API Fails)

Stamp these exact metadata lines at the top of the ticket body:

```markdown
Parent: #<PARENT_NUM>
Blocked by: #<BLOCKER_NUM> (or None)
```

Also append `- [ ] #<CHILD_NUM> <Ticket Title>` to the parent issue body.

---

## 4. Ticket Body Structure

Every ticket created by `/map-version` must include:

- **Parent / Blocked by** metadata
- **REQUIRED VISUAL ASSET:** `<filename>.png` (or `None`)
- **File Boundaries:**
  - `CREATE`: exact new file paths
  - `SURGICAL EDIT`: exact existing file paths
  - `DO NOT TOUCH`: protected files/directories
- **Context7 MCP Targets:** libraries/frameworks to verify before coding
- **Acceptance Criteria**
- **What You Will See When Done (Demo):** one plain-English user-observable check

---

## 5. Fetching & Checking Blockers (`/build-ticket`)

```bash
# Fetch target ticket
gh issue view <NUM> --repo <github-owner>/<repo-name> --json number,title,state,body

# Verify every blocker is CLOSED before editing any file
gh issue view <BLOCKER_NUM> --repo <github-owner>/<repo-name> --json number,title,state
```

If any blocker has `"state": "OPEN"`, stop and tell the student which blocker ticket must be finished first.

---

## 6. Comment-Before-Close Protocol

Never close an issue silently. Post a structured closeout comment first, then close:

```bash
gh issue comment <NUM> --repo <github-owner>/<repo-name> --body "$(cat <<'EOF'
### Ticket Closeout
- **Changed files:** <file list>
- **Checks run:** <lint / typecheck / tests>
- **Manual demo verified:** Yes
- **Mastery check:** <mastered | needs-review>
EOF
)"

gh issue close <NUM> --repo <github-owner>/<repo-name> --reason completed
```

---

## 7. Version Completion Gate (`/ship-version`)

Confirm zero open tickets remain for Version `<N>` (excluding `<PARENT_NUM>`, which closes during final Git closeout):

```bash
gh issue list --repo <github-owner>/<repo-name> --label "version:v<N>" --state open --json number,title
```
