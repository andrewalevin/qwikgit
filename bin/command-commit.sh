#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$SCRIPT_DIR/lib/finder-git-repo-select-dir.sh"
source "$SCRIPT_DIR/lib/git-add-commit-push.sh"

show_help() {
  printf 'Usage: qwikgit commit [message]\n'
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  show_help
  exit 0
fi

COMMIT="${*:-$(date '+%Y-%m-%d %H:%M:%S')}"

find_git_repo_select_dir || exit 1

git_add_commit_and_push_view "$COMMIT" || exit 1

printf '✅ Commit and push completed successfully.\n'