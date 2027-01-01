#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$SCRIPT_DIR/lib/finder-git-repo-select-dir.sh"
source "$SCRIPT_DIR/lib/git-add-commit-push.sh"
source "$SCRIPT_DIR/lib/git-tag.sh"
source "$SCRIPT_DIR/lib/version-detector.sh"

show_help() {
  printf 'Usage: qwikgit tag [version]\n'
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  show_help
  exit 0
fi

if [[ $# -gt 1 ]]; then
  printf '❌ Too many arguments.\n' >&2
  show_help >&2
  exit 1
fi

find_git_repo_select_dir || exit 1

TAG="${1:-}"

if [[ -z "$TAG" ]]; then
  VERSION="$(get_version)" || exit 1
  TAG="v$VERSION"
fi

git_add_commit_and_push_view "Tag $TAG" || exit 1

git_tag_and_push_view "$TAG" || exit 1

printf '✅ Tag published successfully.\n'