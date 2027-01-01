#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$SCRIPT_DIR/lib/finder-git-repo-select-dir.sh"
source "$SCRIPT_DIR/lib/git-pull.sh"

show_help() {
  printf 'Usage: qwikgit pull\n'
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  show_help
  exit 0
fi

if [[ $# -gt 0 ]]; then
  printf '❌ Unexpected arguments.\n' >&2
  show_help >&2
  exit 1
fi

find_git_repo_select_dir || exit 1

git_pull_view || exit 1

printf '✅ Pull completed successfully.\n'