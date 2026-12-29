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

find_git_repo_select_dir || exit 1
printf '\n'

git_add_changes || return 1
printf '\n'

COMMIT_MESSAGE="$*"
COMMIT_MESSAGE="${COMMIT_MESSAGE:-$(date '+%Y-%m-%d %H:%M:%S')}"
git_commit_if_needed "$COMMIT_MESSAGE" || return 1
printf '\n'

git_push_if_needed || return 1
printf '\n'

printf '✅ Commit and push completed successfully.\n'