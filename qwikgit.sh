#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
🍷 QwikGit - Git automation CLI

Usage:
  qwikgit [command] [arguments]

Commands:
  commit, c    Git Add, Commit & Push
  tag, t       Git Tag: Add, Commit, Push & Tag

Options:
  -h, --help   Show this help
EOF
}

case "${1:-commit}" in
  commit|c)
    if [[ $# -gt 0 ]]; then
      shift
    fi
    exec "$SCRIPT_DIR/bin/git-add-commit-push.sh" "$@"
    ;;

  tag|t)
    shift
    exec "$SCRIPT_DIR/bin/git-add-commit-push-tag.sh" "$@"
    ;;

  -h|--help)
    show_help
    ;;

  *)
    show_help
    ;;
esac
