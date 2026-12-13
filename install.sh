#!/usr/bin/env bash
set -euo pipefail

REPO_RAW="https://raw.githubusercontent.com/ndisisnd/kermit/main"
# Claude Code reads user-level skills from ~/.claude/skills/.
CLAUDE_SKILL_DIR="${HOME}/.claude/skills/kermit"
# The skill body lives under skills/kermit/ in the repo so only it ships,
# not the whole repo. Everything below is fetched relative to this prefix.
SKILL_SRC="skills/kermit"
# Every top-level ref SKILL.md loads. Keep in sync with the repo's skills/kermit/refs/
# dir — a curl-piped install can't list the repo, so a missing entry ships a broken skill.
REFS=("protocol-init.md" "template-commit.md")

while [ "$#" -gt 0 ]; do
  case "$1" in
    -h|--help)
      echo "Usage: install.sh"
      echo "  Installs kermit for Claude Code at ${CLAUDE_SKILL_DIR}"
      exit 0
      ;;
    *) echo "Unknown option: $1 (try --help)" >&2; exit 1 ;;
  esac
done

# Resolve a local checkout dir if this script was run from one (git clone + ./install.sh).
# When piped through `curl ... | bash` there is no local file, so we download instead.
SCRIPT_DIR=""
if [ "${BASH_SOURCE[0]:-bash}" != "bash" ] && [ -f "${BASH_SOURCE[0]}" ]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

# fetch <repo-relative-path> <dest> — copy from the local checkout if present, else download.
fetch() {
  if [ -n "${SCRIPT_DIR}" ] && [ -f "${SCRIPT_DIR}/$1" ]; then
    cp "${SCRIPT_DIR}/$1" "$2"
  else
    curl -fsSL "${REPO_RAW}/$1" -o "$2"
  fi
}

echo "Installing kermit → ${CLAUDE_SKILL_DIR}"

# Wipe any previous install so files retired or renamed in an upgrade don't linger
# (e.g. the v3 agents/, pref.json and state.json). The skill dir holds only shipped
# files, so a full wipe is safe and guarantees the install matches this version exactly.
rm -rf "${CLAUDE_SKILL_DIR}"
mkdir -p "${CLAUDE_SKILL_DIR}/refs"

fetch "${SKILL_SRC}/SKILL.md" "${CLAUDE_SKILL_DIR}/SKILL.md"
for r in "${REFS[@]}"; do
  fetch "${SKILL_SRC}/refs/${r}" "${CLAUDE_SKILL_DIR}/refs/${r}"
done

echo "Done. Installed → ${CLAUDE_SKILL_DIR}"
echo
echo "kermit is a commit style rule: Conventional Commits with emoji, a plain-English summary plus technical detail, linked to your spec, with a matching CHANGELOG.md entry."
echo
echo "→ Run \"/kermit --init\" in any repo to set it up. Upgrading from v3? --init also removes the old settings and hooks."
echo

printf '\033[35mThank you JC \342\235\244\357\270\217\033[0m\n'
