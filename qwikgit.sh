#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF

🍷 QwikGit - Git automation CLI

Usage:
  qwikgit [command] [arguments]

Commands:
  commit, c       Git Add, Commit & Push
  tag, t          Git Add, Commit, Push & Tag
  release, r      Git Add, Commit, Push, Tag & GitHub Release

Options:
  -h, --help      Show this help

Examples:
  qwikgit
  qwikgit commit "Fix bug"
  qwikgit tag v1.2.3
  qwikgit release v1.2.3
  qwikgit release v1.2.3 --title "QwikGit"

EOF
}

case "${1:-commit}" in
  commit|c)
    if [[ $# -gt 0 ]]; then
      shift
    fi
    exec "$SCRIPT_DIR/bin/command-commit.sh" "$@"
    ;;

  tag|t)
    shift
    exec "$SCRIPT_DIR/bin/command-tag.sh" "$@"
    ;;

  release|r)
    shift
    exec "$SCRIPT_DIR/bin/command-release.sh" "$@"
    ;;


  pull|p)
    shift
    exec "$SCRIPT_DIR/bin/command-pull.sh" "$@"
    ;;

  -h|--help)
    show_help
    ;;

  *)
    printf '❌ Unknown command: %s\n' "$1" >&2
    show_help >&2
    exit 1
    ;;
esac
