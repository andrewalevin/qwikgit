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
  VERSION="$(get_version)" || {
    printf '❌ Project version not found.\n' >&2
    exit 1
  }

  TAG="v$VERSION"
fi

git_validate_tag "$TAG" || exit 1

git_add_changes || exit 1
printf '\n'

git_commit_if_needed "Release $TAG" || exit 1
printf '\n'

git_push_if_needed || exit 1
printf '\n'


printf '🚀 Creating Git tag and pushing: 🏷 Tag: %s\n' "$TAG"

git_create_tag_if_needed "$TAG" || exit 1

git_push_tag_if_needed "$TAG" || exit 1
printf '\n'


printf '\n✅ Tag published successfully: %s\n' "$TAG"
