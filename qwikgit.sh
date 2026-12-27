#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

case "${1:-}" in
  12)
    shift
    exec "$SCRIPT_DIR/bin/git-add-commit-push.sh" "$@"
    ;;

  23)
    shift
    exec "$SCRIPT_DIR/bin/git-add-commit-push-tag-release.sh" "$@"
    ;;

  *)
    cat <<EOF
QwikGit - Git automation CLI

Usage:
  qwikgit 12 [commit message]
  qwikgit 23

Commands:
  12    Git Add, Commit & Push
  23    Git Release: Commit, Push & Tag
EOF
    exit 1
    ;;
esac
