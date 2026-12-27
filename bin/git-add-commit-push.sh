
#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$SCRIPT_DIR/lib/git-project-finder.sh"
source "$SCRIPT_DIR/lib/git-workflow.sh"

show_help() {
  printf 'Usage: qwikgit commit [message]\n'
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  show_help
  exit 0
fi

COMMIT_MESSAGE="$*"
COMMIT_MESSAGE="${COMMIT_MESSAGE:-$(date '+%Y-%m-%d %H:%M:%S')}"

prepare_git_root || exit 1

git_commit_and_push "$COMMIT_MESSAGE"
