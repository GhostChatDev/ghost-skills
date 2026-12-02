#!/usr/bin/env bash
# add-ghost-skills.sh
# Copy the Ghost Skills game/audio/motion library into your own project.
#
# Usage:
#   ./add-ghost-skills.sh <target-project-dir> [--ref <branch-or-tag>] [--only a,b,c]
#
#   <target-project-dir>  the project you are adding the skills to (default: .)
#   --ref <name>          copy from this branch, tag or commit (default: main)
#   --only a,b,c          copy just these skills (default: every skill in the manifest)
#   --dest <path>         where in the project (default: skills/ghost-game-engine); for agents that load
#                         Agent Skills by themselves use their skills folder, e.g. .claude/skills
#
# Examples:
#   ./add-ghost-skills.sh ~/code/my-game
#   ./add-ghost-skills.sh ~/code/my-game --only phaser-2d,zzfx-sound-effects
#   ./add-ghost-skills.sh . --ref ghost-code/work-only-in-the-selected-repository-gho-mwwa7nvd
#
# Needs: bash and curl (macOS and Linux have both). Nothing is installed.

set -euo pipefail

TARGET="."
REF="main"
ONLY=""
DEST_REL="skills/ghost-game-engine"

while [ $# -gt 0 ]; do
  case "$1" in
    --ref)  REF="${2:-}"; shift 2 ;;
    --only) ONLY="${2:-}"; shift 2 ;;
    --dest) DEST_REL="${2:-}"; shift 2 ;;
    -h|--help) sed -n '2,22p' "$0"; exit 0 ;;
    *) TARGET="$1"; shift ;;
  esac
done

if [ ! -d "$TARGET" ]; then
  echo "No such folder: $TARGET" >&2
  exit 1
fi

# GHOST_SKILLS_FROM=<folder> copies from a local checkout instead (offline, or to test changes before they merge).
if [ -n "${GHOST_SKILLS_FROM:-}" ]; then BASE="file://$(cd "$GHOST_SKILLS_FROM" && pwd)/skills/ghost-game-engine"
else BASE="https://raw.githubusercontent.com/GhostChatDev/ghost-skills/${REF}/skills/ghost-game-engine"; fi
fetch() { # url file: says what went wrong (a wrong --ref is 404; 429 means GitHub asks you to wait)
  local code
  code=$(curl -sS -L -w '%{http_code}' -o "$2" "$1") || { echo "FAIL $1: no connection" >&2; return 1; }
  case "$code" in
    200|000) return 0 ;;
    404) echo "FAIL $1: not found (HTTP 404). Check --ref (${REF}) and --only names." >&2 ;;
    429) echo "FAIL $1: GitHub is rate-limiting this network (HTTP 429). Wait a minute and run again." >&2 ;;
    *) echo "FAIL $1: HTTP $code" >&2 ;;
  esac
  return 1
}
DEST="${TARGET}/${DEST_REL}"
TMP="$(mktemp)"
trap 'rm -f "$TMP"' EXIT

mkdir -p "$DEST"

# 1. The index an agent reads first, and the machine-readable list of skills.
fetch "${BASE}/manifest.json" "$TMP" || exit 1
cp "$TMP" "${DEST}/manifest.json"
fetch "${BASE}/README.md" "${DEST}/README.md" || exit 1
echo "ok   README.md (skill index)"
echo "ok   manifest.json"

# 2. Every skill file the manifest lists (or only the ones asked for).
# (the manifest's schema notes also contain the words "SKILL.md", so match real paths only)
PATHS="$(grep -oE '"[a-z0-9][a-z0-9-]*/SKILL\.md"' "$TMP" | tr -d '"' | sort -u)"

if [ -z "$PATHS" ]; then
  echo "FAIL no skill paths found in manifest.json" >&2
  exit 1
fi

copied=0
for p in $PATHS; do
  name="${p%/SKILL.md}"
  if [ -n "$ONLY" ]; then
    case ",${ONLY}," in
      *",${name},"*) : ;;
      *) continue ;;
    esac
  fi
  mkdir -p "${DEST}/${name}"
  fetch "${BASE}/${p}" "${DEST}/${name}/SKILL.md" || exit 1
  printf 'ok   %s/SKILL.md\n' "$name"
  copied=$((copied + 1))
done

if [ "$copied" -eq 0 ]; then
  echo "Nothing copied — check the --only list: ${ONLY}" >&2
  exit 1
fi

echo
echo "Done: ${copied} skills in ${DEST}"
echo "Next: add one line to your project's AGENTS.md:"
echo "  Before any game work, read ${DEST}/README.md and follow every skill that matches the task."
