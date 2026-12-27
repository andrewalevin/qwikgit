#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$SCRIPT_DIR/lib/git-project-finder.sh"
source "$SCRIPT_DIR/lib/git-workflow.sh"

COMMIT_MESSAGE="$*"

prepare_git_root || exit 1

if [[ -z "$COMMIT_MESSAGE" ]]; then
  COMMIT_MESSAGE="$(date '+%Y-%m-%d %H:%M:%S')"
fi

git_commit_and_push "$COMMIT_MESSAGE"
