#!/usr/bin/env bash
#
# Classroom environment setup wizard.
# Generated from skills/setup-env/templates/setup-env.template.sh.
#
# Everything above the "# STAGES" marker is the shared wizard library:
# do not hand-edit it. Author project stages strictly below "# STAGES".
#
# Keep this file pure ASCII with LF line endings for Windows Git Bash,
# macOS, and Linux compatibility.

set -euo pipefail

# Guard every tput call with || true so macOS / minimal terminfo never crashes under set -e.
if [[ -t 1 ]] && command -v tput >/dev/null 2>&1 && [[ "$(tput colors 2>/dev/null || echo 0)" -ge 8 ]]; then
  BOLD=$(tput bold 2>/dev/null || true)
  DIM=$(tput dim 2>/dev/null || true)
  RESET=$(tput sgr0 2>/dev/null || true)
  BLUE=$(tput setaf 4 2>/dev/null || true)
  GREEN=$(tput setaf 2 2>/dev/null || true)
  YELLOW=$(tput setaf 3 2>/dev/null || true)
else
  BOLD=""; DIM=""; RESET=""; BLUE=""; GREEN=""; YELLOW=""
fi

TOTAL_STAGES=0
_STAGE_INDEX=0
ENV_FILE="${ENV_FILE:-.env.local}"
ENV_EXAMPLE="${ENV_EXAMPLE:-.env.example}"
WRITTEN_ENV=()
WRITTEN_SECRET=()
WRITTEN_VAR=()
SKIPPED=()
_VALIDATED_KEYS=()
_IMPORTED_FILES=()

_clear() {
  [[ -t 1 ]] || return 0
  if command -v tput >/dev/null 2>&1 && tput clear 2>/dev/null; then
    return 0
  fi
  printf '\033[2J\033[3J\033[H'
}

_strip_cr() {
  printf '%s' "${1%$'\r'}"
}

_unquote() {
  local val="$1" sq="'\\''"
  val="${val%$'\r'}"
  if [[ ${#val} -ge 2 && "$val" == \'*\' ]]; then
    val="${val:1:${#val}-2}"
    val="${val//"$sq"/\'}"
  elif [[ ${#val} -ge 2 && "$val" == \"*\" ]]; then
    val="${val:1:${#val}-2}"
  fi
  printf '%s' "$val"
}

_mark_validated() {
  local key="$1" existing
  for existing in "${_VALIDATED_KEYS[@]:-}"; do
    [[ "$existing" == "$key" ]] && return 0
  done
  _VALIDATED_KEYS+=("$key")
}

_is_validated() {
  local key="$1" existing
  for existing in "${_VALIDATED_KEYS[@]:-}"; do
    [[ "$existing" == "$key" ]] && return 0
  done
  return 1
}

banner() {
  _clear
  printf '\n%s%s  %s%s\n' "$BOLD" "$BLUE" "$1" "$RESET"
  printf '%s  %s stage(s) -> writes to %s%s\n\n' "$DIM" "$TOTAL_STAGES" "$ENV_FILE" "$RESET"
  printf '%s  Your terminal captures secrets locally so nothing enters AI chat.\n' "$DIM"
  printf '  Press Ctrl-C anytime; re-runs keep values you already saved.%s\n' "$RESET"
  pause "Press Enter to start"
}

stage() {
  _clear
  _STAGE_INDEX=$((_STAGE_INDEX + 1))
  printf '\n%s%s> Stage %s/%s - %s%s\n' \
    "$BOLD" "$BLUE" "$_STAGE_INDEX" "$TOTAL_STAGES" "$1" "$RESET"
}

say()  { printf '  %s\n' "$1"; }
step() { printf '  %s*%s %s\n' "$BLUE" "$RESET" "$1"; }
why()  { printf '  %sWhy:%s %s\n' "$DIM" "$RESET" "$1"; }
note() { printf '  %s%s%s\n' "$DIM" "$1" "$RESET"; }
warn() { printf '  %s[!] %s%s\n' "$YELLOW" "$1" "$RESET"; }

open_url() {
  local url="$1"
  printf '  %s-> opening%s %s\n' "$GREEN" "$RESET" "$url"
  {
    if   command -v wslview      >/dev/null 2>&1; then wslview "$url"
    elif command -v explorer.exe >/dev/null 2>&1; then explorer.exe "$url"
    elif command -v xdg-open     >/dev/null 2>&1; then xdg-open "$url"
    elif command -v open         >/dev/null 2>&1; then open "$url"
    else false
    fi
  } >/dev/null 2>&1 || warn "Could not open browser automatically. Visit manually: $url"
}

pause() {
  printf '  %s%s%s ' "$DIM" "${1:-Press Enter to continue}" "$RESET"
  read -r _ || true
}

confirm() {
  local reply=""
  printf '  %s? %s [y/N] %s' "$YELLOW" "$1" "$RESET"
  read -r reply || true
  reply="${reply%$'\r'}"
  [[ "$reply" =~ ^[Yy] ]]
}

_read_key_from_file() {
  local file="$1" key="$2" line="" matched=""
  [[ -f "$file" ]] || return 1
  while IFS= read -r line || [[ -n "$line" ]]; do
    line="${line%$'\r'}"
    if [[ "$line" =~ ^(export[[:space:]]+)?${key}=(.*)$ ]]; then
      matched="${BASH_REMATCH[2]}"
    fi
  done < "$file"
  [[ -n "$matched" ]] || return 1
  _unquote "$matched"
}

_existing() {
  _read_key_from_file "$ENV_FILE" "$1"
}

validate_non_empty() {
  local val="$1"
  if [[ -z "$val" ]]; then
    warn "Value cannot be empty. Please enter or paste a value."
    return 1
  fi
  return 0
}

validate_regex() {
  local val="$1" pattern="$2" hint="$3"
  if [[ -z "$val" ]]; then
    warn "Value cannot be empty. Please enter or paste a value."
    return 1
  fi
  if [[ ! "$val" =~ $pattern ]]; then
    warn "$hint"
    return 1
  fi
  return 0
}

validate_url() {
  local val="$1"
  if [[ -z "$val" ]]; then
    warn "URL cannot be empty. Example: http://localhost:3000"
    return 1
  fi
  if [[ "$val" == *[[:space:]]* ]]; then
    warn "URL contains spaces or line breaks. Copy only the single URL."
    return 1
  fi
  if [[ ! "$val" =~ ^https?:// ]]; then
    warn "URL must start with http:// or https:// (got length ${#val})."
    return 1
  fi
  return 0
}

validate_mongo_uri() {
  local val="$1"
  if [[ -z "$val" ]]; then
    warn "MONGODB_URI cannot be empty. Paste the full mongodb+srv:// or mongodb:// URL."
    return 1
  fi
  if [[ "$val" == *[[:space:]]* ]]; then
    warn "MONGODB_URI contains spaces or line breaks. Copy only the single URI line."
    return 1
  fi
  if [[ ! "$val" =~ ^mongodb(\+srv)?:// ]]; then
    warn "Value does not start with mongodb:// or mongodb+srv:// (length ${#val}). It looks like you pasted just the password or another link instead of the full connection string."
    return 1
  fi
  if [[ "$val" == *'<'* || "$val" == *'>'* ]]; then
    warn "MONGODB_URI still contains < or > angle brackets. Replace <db_password> with your real password and remove the brackets."
    return 1
  fi
  if [[ "$val" == *'db_password'* ]]; then
    warn "MONGODB_URI still contains the literal placeholder 'db_password'. Replace it with your real database user password."
    return 1
  fi
  if [[ "$val" != *'@'* ]]; then
    warn "MONGODB_URI is missing '@' between credentials and host. Copy the complete connection string from Atlas -> Connect -> Drivers."
    return 1
  fi
  local after_scheme="${val#*://}"
  local host_and_path="${after_scheme##*@}"
  local after_host=""
  local db_name=""
  if [[ "$host_and_path" == */* ]]; then
    after_host="${host_and_path#*/}"
    db_name="${after_host%%\?*}"
  fi
  if [[ -z "${db_name//\//}" ]]; then
    warn "Heads-up: no database name path is set before '?' (for example, /next-offer?retryWrites=true). Without one, collections land in the default 'test' database. (Continuing.)"
  fi
  return 0
}

generate_secret() {
  if command -v node >/dev/null 2>&1; then
    node -e "process.stdout.write(require('crypto').randomBytes(32).toString('base64url'))"
  elif command -v openssl >/dev/null 2>&1; then
    openssl rand -base64 32 | tr -d '\r\n=' | tr '+/' '-_'
  elif command -v python3 >/dev/null 2>&1; then
    python3 -c "import secrets; print(secrets.token_urlsafe(32), end='')"
  else
    return 1
  fi
}

ask() {
  local key="$1" prompt="$2" validator="${3:-}" current input s=$'\001' e=$'\002' p rc=0
  current=$(_existing "$key" || true)
  while true; do
    rc=0
    input=""
    p="  $s$BOLD$e$prompt$s$RESET$e "
    [[ -n "$current" ]] && p+="$s$DIM$e[Enter keeps current]$s$RESET$e "
    read -e -r -p "$p" input || rc=1
    input="${input%$'\r'}"
    if (( rc )) && [[ -z "$input" ]]; then return 1; fi
    if [[ -z "$input" && -n "$current" ]]; then
      input="$current"
    fi
    if [[ -n "$validator" ]]; then
      if ! "$validator" "$input"; then
        continue
      fi
      _mark_validated "$key"
    fi
    printf -v "$key" '%s' "$input"
    return 0
  done
}

ask_secret() {
  local key="$1" prompt="$2" validator="${3:-}" current input rc=0
  current=$(_existing "$key" || true)
  note "(Hidden input: nothing appears when you paste or type, and the cursor will not move."
  note " That is intentional security behavior -- it IS being captured."
  note " Windows paste: Right-click -> Paste [most reliable], Shift+Insert, or Ctrl+V. Then press Enter.)"
  while true; do
    rc=0
    input=""
    if [[ -n "$current" ]]; then
      printf '  %s%s%s %s[Enter keeps current]%s ' "$BOLD" "$prompt" "$RESET" "$DIM" "$RESET"
    else
      printf '  %s%s%s ' "$BOLD" "$prompt" "$RESET"
    fi
    IFS= read -rs input || rc=1
    printf '\n'
    input="${input%$'\r'}"
    if (( rc )) && [[ -z "$input" ]]; then return 1; fi
    if [[ -z "$input" && -n "$current" ]]; then
      input="$current"
    elif [[ -z "$input" ]]; then
      warn "Input was empty. Nothing was saved. Please paste the value and press Enter."
      continue
    fi
    if [[ -n "$validator" ]]; then
      if ! "$validator" "$input"; then
        continue
      fi
      _mark_validated "$key"
    fi
    printf -v "$key" '%s' "$input"
    return 0
  done
}

import_env_key() {
  local target_key="$1" source_file="$2" source_key="${3:-$1}" val=""
  source_file="$(_unquote "$source_file")"
  if [[ "$source_file" == "~/"* ]]; then
    source_file="${HOME}/${source_file#~/}"
  fi
  if [[ ! -f "$source_file" ]]; then
    warn "File not found: $source_file"
    return 1
  fi
  if ! val="$(_read_key_from_file "$source_file" "$source_key")"; then
    warn "Key '$source_key' was not found or is empty in $source_file."
    return 1
  fi
  if [[ -z "$val" ]]; then
    warn "Key '$source_key' is empty in $source_file."
    return 1
  fi
  printf -v "$target_key" '%s' "$val"
  _IMPORTED_FILES+=("$source_file")
  printf '  %s[OK] read%s %s from file (length %s)\n' "$GREEN" "$RESET" "$target_key" "${#val}"
  return 0
}

ask_or_import_secret() {
  local key="$1" prompt="$2" validator="${3:-}" file_hint="${4:-atlas-credentials.env}" source_key="${5:-$1}"
  local current="" file_path="" imported_val="" rc=0
  current=$(_existing "$key" || true)
  if [[ -n "$current" ]]; then
    say "A value for $key is already saved in $ENV_FILE (length ${#current})."
    if ! confirm "Replace the existing $key?"; then
      printf -v "$key" '%s' "$current"
      if [[ -n "$validator" ]] && "$validator" "$current"; then
        _mark_validated "$key"
      fi
      return 0
    fi
  fi

  if confirm "Did you download a credentials file (like $file_hint)?"; then
    note "Tip: You can drag and drop the file into this terminal, or type/paste its full path."
    note "Only $source_key will be read; other keys in $ENV_FILE stay untouched."
    while true; do
      rc=0
      file_path=""
      printf '  %sPath to %s:%s ' "$BOLD" "$file_hint" "$RESET"
      read -e -r file_path || rc=1
      file_path="${file_path%$'\r'}"
      if (( rc )) && [[ -z "$file_path" ]]; then return 1; fi
      if [[ -z "$file_path" ]]; then
        warn "No path entered. Switching to manual paste."
        break
      fi
      if import_env_key "$key" "$file_path" "$source_key"; then
        imported_val="${!key}"
        if [[ -n "$validator" ]]; then
          if ! "$validator" "$imported_val"; then
            warn "The value imported from that file failed validation. Fix the file or paste manually."
            if confirm "Try pasting manually instead?"; then
              break
            fi
            continue
          fi
          _mark_validated "$key"
        fi
        warn "Remember to delete '$file_hint' after setup finishes so credentials do not sit in Downloads."
        return 0
      fi
      if confirm "Try pasting manually instead?"; then
        break
      fi
    done
  fi

  ask_secret "$key" "$prompt" "$validator"
}

write_env() {
  local key="$1" value="$2" status_note="${3:-}" tmp sq="'\\''" detail=""
  if [[ -z "$value" ]]; then
    warn "Refusing to write empty value for $key -> $ENV_FILE."
    return 1
  fi
  [[ -e "$ENV_FILE" ]] || (umask 077 && : > "$ENV_FILE")
  tmp=$(mktemp)
  grep -vE "^(export[[:space:]]+)?${key}=" "$ENV_FILE" > "$tmp" || true
  printf "%s='%s'\n" "$key" "${value//\'/$sq}" >> "$tmp"
  cat "$tmp" > "$ENV_FILE"
  rm -f "$tmp"
  printf -v "$key" '%s' "$value"
  WRITTEN_ENV+=("$key")
  if [[ -n "$status_note" ]]; then
    detail="$status_note, length ${#value}"
  elif _is_validated "$key"; then
    detail="format looks valid, length ${#value}"
  else
    detail="length ${#value}"
  fi
  printf '  %s[OK] saved%s %s -> %s (%s)\n' "$GREEN" "$RESET" "$key" "$ENV_FILE" "$detail"
}

set_secret() {
  local name="$1" value="$2"
  if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
    if printf '%s' "$value" | gh secret set "$name" >/dev/null 2>&1; then
      WRITTEN_SECRET+=("$name")
      printf '  %s[OK] set%s GitHub secret %s\n' "$GREEN" "$RESET" "$name"
      return 0
    fi
  fi
  SKIPPED+=("GitHub secret $name (run: gh secret set $name)")
  warn "Skipped GitHub secret $name (gh not ready)."
}

set_var() {
  local name="$1" value="$2"
  if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
    if gh variable set "$name" --body "$value" >/dev/null 2>&1; then
      WRITTEN_VAR+=("$name")
      printf '  %s[OK] set%s GitHub variable %s\n' "$GREEN" "$RESET" "$name"
      return 0
    fi
  fi
  SKIPPED+=("GitHub variable $name (run: gh variable set $name)")
  warn "Skipped GitHub variable $name (gh not ready)."
}

verify_env_file() {
  local keys=() line="" key="" val="" missing=0 seen=""
  if [[ -f "$ENV_EXAMPLE" ]]; then
    while IFS= read -r line || [[ -n "$line" ]]; do
      line="${line%$'\r'}"
      [[ -z "$line" || "$line" =~ ^[[:space:]]*# ]] && continue
      if [[ "$line" =~ ^(export[[:space:]]+)?([A-Za-z_][A-Za-z0-9_]*)= ]]; then
        key="${BASH_REMATCH[2]}"
        keys+=("$key")
        seen+=" $key "
      fi
    done < "$ENV_EXAMPLE"
  fi
  for key in "${WRITTEN_ENV[@]:-}"; do
    [[ -z "$key" ]] && continue
    if [[ "$seen" != *" $key "* ]]; then
      keys+=("$key")
      seen+=" $key "
    fi
  done

  (( ${#keys[@]} )) || return 0
  printf '  %sKey check (%s - lengths only, never values):%s\n' "$DIM" "$ENV_FILE" "$RESET"
  for key in "${keys[@]}"; do
    val=$(_existing "$key" || true)
    if [[ -n "$val" ]]; then
      printf '    %s[OK]%s %s: SET (len %s)\n' "$GREEN" "$RESET" "$key" "${#val}"
    else
      printf '    %s[!]%s %s: MISSING\n' "$YELLOW" "$RESET" "$key"
      missing=$((missing + 1))
    fi
  done
  if (( missing > 0 )); then
    warn "$missing key(s) still missing in $ENV_FILE. Re-run this script or fill them in your editor."
  fi
}

_uses_mongo() {
  local key
  for key in "${WRITTEN_ENV[@]:-}"; do
    [[ "$key" == "MONGODB_URI" ]] && return 0
  done
  if [[ -f "$ENV_EXAMPLE" ]] && grep -qE "^(export[[:space:]]+)?MONGODB_URI=" "$ENV_EXAMPLE"; then
    return 0
  fi
  return 1
}

finish() {
  _clear
  printf '\n%s%s  [OK] Setup complete%s\n' "$BOLD" "$GREEN" "$RESET"
  (( ${#WRITTEN_ENV[@]} ))    && note "Saved ${#WRITTEN_ENV[@]} key(s) to $ENV_FILE: ${WRITTEN_ENV[*]}"
  (( ${#WRITTEN_SECRET[@]} )) && note "Set ${#WRITTEN_SECRET[@]} GitHub secret(s): ${WRITTEN_SECRET[*]}"
  (( ${#WRITTEN_VAR[@]} ))    && note "Set ${#WRITTEN_VAR[@]} GitHub variable(s): ${WRITTEN_VAR[*]}"
  printf '\n'
  verify_env_file
  if (( ${#_IMPORTED_FILES[@]} )); then
    printf '\n'
    warn "Cleanup: delete downloaded credentials file(s) now that values are saved in $ENV_FILE:"
    for item in "${_IMPORTED_FILES[@]}"; do
      note "  - $item"
    done
  fi
  if (( ${#SKIPPED[@]} )); then
    printf '\n'
    warn "Skipped items to configure manually:"
    for item in "${SKIPPED[@]}"; do
      note "  - $item"
    done
  fi
  printf '\n'
  note "Next smoke tests (one command per line, zero secrets printed):"
  note "  git check-ignore -v $ENV_FILE"
  if _uses_mongo; then
    note "  MongoDB connectivity check (prints CONNECTED OK or plain-English Atlas fix):"
    printf '  %s\n' "node -e \"const fs=require('fs');const q=s=>(s.length>=2&&s[0]===s[s.length-1]&&(s.charCodeAt(0)===34||s.charCodeAt(0)===39))?s.slice(1,-1):s;const line=fs.readFileSync('$ENV_FILE','utf8').split(/\r?\n/).find(l=>/^(export\s+)?MONGODB_URI=/.test(l))||'';const uri=q(line.slice(line.indexOf('=')+1).trim());const {MongoClient}=require('mongodb');if(!/^mongodb(\+srv)?:\/\//.test(uri)){console.log('ERROR: Invalid scheme -> Paste the full mongodb+srv:// or mongodb:// URI, not just the password.');process.exit(1);}const c=new MongoClient(uri,{serverSelectionTimeoutMS:8000});c.connect().then(()=>c.db().admin().ping()).then(()=>{console.log('CONNECTED OK');return c.close();}).catch(e=>{const m=String(e&&e.message||e);if(/querySrv|ENOTFOUND/i.test(m)){console.log('ERROR: querySrv ENOTFOUND -> In Atlas Connect -> Drivers, check Legacy SRV string and copy the mongodb://... URI.');}else if(/bad auth|Authentication failed/i.test(m)){console.log('ERROR: bad auth -> Password mismatch or unencoded special char (@ : / ? # %). Use letters and numbers only.');}else if(/Invalid scheme/i.test(m)){console.log('ERROR: Invalid scheme -> Copy the full mongodb+srv:// or mongodb:// URI.');}else{console.log('ERROR: '+m.replace(/mongodb(\+srv)?:\/\/\S+/gi,'<REDACTED_URI>'));}process.exit(1);});\""
  fi
  printf '\n'
}

# --------------------------------------------------------------------------
# STAGES
# Replace the example stage below with project stages inside run_wizard().
# --------------------------------------------------------------------------

run_wizard() {
  TOTAL_STAGES=1

  banner "Project environment setup"

  stage "Example API key"
  why "The app uses this key to authenticate with the external API."
  open_url "https://example.com/dashboard/api-keys"
  step "Copy your API key from the dashboard."
  ask_secret EXAMPLE_API_KEY "Paste EXAMPLE_API_KEY:" validate_non_empty
  write_env EXAMPLE_API_KEY "$EXAMPLE_API_KEY"

  # --- Example: local auto-generated secret (e.g. BETTER_AUTH_SECRET) ---
  # stage "Auth signing secret (auto-generated)"
  # why "Generating a random secret locally keeps sessions secure without any signup or copy-paste."
  # BETTER_AUTH_SECRET=$(_existing BETTER_AUTH_SECRET || true)
  # if [[ -z "$BETTER_AUTH_SECRET" ]]; then
  #   BETTER_AUTH_SECRET="$(generate_secret)"
  #   write_env BETTER_AUTH_SECRET "$BETTER_AUTH_SECRET" "generated locally"
  # else
  #   say "Keeping existing BETTER_AUTH_SECRET in $ENV_FILE (length ${#BETTER_AUTH_SECRET})."
  # fi

  # --- Example: MongoDB Atlas URI (file import or manual paste + validation) ---
  # stage "MongoDB Atlas connection string"
  # why "Letters-and-numbers passwords avoid URL errors, and 0.0.0.0/0 prevents sudden blocks when your IP changes."
  # open_url "https://cloud.mongodb.com/"
  # step "Project Tags: skip -> Click Next."
  # step "Create Cluster: pick M0 Free, leave defaults, click Create Deployment."
  # step "Database User: use letters and numbers ONLY for the password."
  # step "Network Access: add 0.0.0.0/0, leave 6-hour temporary unchecked, wait for green Active."
  # step "Connect -> Drivers: copy the URI (check Legacy SRV if you later hit querySrv ENOTFOUND)."
  # ask_or_import_secret MONGODB_URI "Paste MONGODB_URI:" validate_mongo_uri "atlas-credentials.env"
  # write_env MONGODB_URI "$MONGODB_URI"

  finish
}

run_wizard "$@"; exit
