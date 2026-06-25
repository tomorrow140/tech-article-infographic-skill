#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SRC="$SCRIPT_DIR/tech-article-infographic"
PROMPT_SRC="$SCRIPT_DIR/universal-prompt.md"

usage() {
  cat <<'EOF'
Usage:
  ./install.sh --target codex
  ./install.sh --dest <directory>

Options:
  --target codex   Install as a Codex Skill under ${CODEX_HOME:-$HOME/.codex}/skills
  --dest DIR       Copy the portable prompt pack to any directory for other agents
  -h, --help       Show this help

Examples:
  ./install.sh --target codex
  ./install.sh --dest ~/agent-prompts/tech-article-infographic
EOF
}

copy_clean() {
  local src="$1"
  local dest="$2"

  if [[ -e "$dest" ]]; then
    local backup="$dest.backup.$(date +%Y%m%d%H%M%S)"
    echo "Existing path found. Backing it up to:"
    echo "  $backup"
    mv "$dest" "$backup"
  fi

  mkdir -p "$(dirname "$dest")"
  cp -R "$src" "$dest"
  find "$dest" -name ".DS_Store" -delete
}

if [[ $# -eq 0 ]]; then
  usage
  exit 1
fi

case "${1:-}" in
  --target)
    if [[ "${2:-}" != "codex" ]]; then
      echo "Supported target: codex" >&2
      exit 1
    fi
    if [[ ! -d "$SKILL_SRC" ]]; then
      echo "Cannot find skill folder: $SKILL_SRC" >&2
      exit 1
    fi
    codex_root="${CODEX_HOME:-$HOME/.codex}"
    dest="$codex_root/skills/tech-article-infographic"
    copy_clean "$SKILL_SRC" "$dest"
    echo "Installed Codex Skill:"
    echo "  $dest"
    echo
    echo "Try this in Codex:"
    echo "  用技术文章生图 Skill，把这段内容生成一张中文手绘解释图。"
    ;;
  --dest)
    dest="${2:-}"
    if [[ -z "$dest" ]]; then
      echo "--dest requires a directory" >&2
      exit 1
    fi
    if [[ ! -f "$PROMPT_SRC" || ! -d "$SKILL_SRC" ]]; then
      echo "Missing prompt pack files." >&2
      exit 1
    fi
    mkdir -p "$dest"
    cp "$SCRIPT_DIR/README.md" "$dest/"
    cp "$PROMPT_SRC" "$dest/"
    cp -R "$SKILL_SRC" "$dest/"
    find "$dest" -name ".DS_Store" -delete
    echo "Copied portable prompt pack:"
    echo "  $dest"
    echo
    echo "Use universal-prompt.md with your agent's custom instructions, skills, memory, or knowledge base."
    ;;
  -h|--help)
    usage
    ;;
  *)
    echo "Unknown option: ${1:-}" >&2
    usage
    exit 1
    ;;
esac
