#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$SCRIPT_DIR/lib/finder-git-repo-select-dir.sh"
source "$SCRIPT_DIR/lib/git-add-commit-push.sh"
source "$SCRIPT_DIR/lib/git-tag.sh"
source "$SCRIPT_DIR/lib/version-detector.sh"
source "$SCRIPT_DIR/lib/github-release.sh"

show_help() {
  printf 'Usage: qwikgit release [version] [--title TITLE]\n'
}

TAG=""
RELEASE_TITLE=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --title)
      if [[ $# -lt 2 || -z "$2" ]]; then
        printf '❌ Missing release title.\n' >&2
        exit 1
      fi

      RELEASE_TITLE="$2"
      shift 2
      ;;

    -h|--help)
      show_help
      exit 0
      ;;

    -*)
      printf '❌ Unknown argument: %s\n' "$1" >&2
      show_help >&2
      exit 1
      ;;

    *)
      if [[ -n "$TAG" ]]; then
        printf '❌ Too many arguments.\n' >&2
        show_help >&2
        exit 1
      fi

      TAG="$1"
      shift
      ;;
  esac
done

find_git_repo_select_dir || exit 1

if [[ -z "$TAG" ]]; then
  VERSION="$(get_version)" || {
    printf '❌ Project version not found.\n' >&2
    exit 1
  }

  TAG="v$VERSION"
fi


git_validate_tag "$TAG" || exit 1

git_add_commit_and_push_view "Release $TAG" || exit 1

git_tag_and_push_view "$TAG" || exit 1

github_create_release_view "$TAG" "$TAG" || exit 1

printf '✅ GitHub Release published successfully: %s\n' "$TAG"
