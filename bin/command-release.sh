#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$SCRIPT_DIR/lib/finder-git-repo-select-dir.sh"
source "$SCRIPT_DIR/lib/git-add-commit-push.sh"
source "$SCRIPT_DIR/lib/git-tag.sh"
source "$SCRIPT_DIR/lib/version-detector.sh"
source "$SCRIPT_DIR/lib/github-release.sh"

show_help() {
  printf 'Usage: qwikgit release\n'
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -h|--help)
      show_help
      exit 0
      ;;

    *)
      printf '❌ Unknown argument: %s\n' "$1" >&2
      show_help >&2
      exit 1
      ;;
  esac
done


find_git_repo_select_dir || exit 1

VERSION="$(get_version)" || exit 1

TAG="v$VERSION"

git_add_commit_and_push_view "Release $TAG" || exit 1

git_tag_and_push_view "$TAG" || exit 1

github_create_release_view "$TAG" "$TAG" || exit 1

printf '✅ GitHub Release published successfully.\n'
