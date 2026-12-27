#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$SCRIPT_DIR/lib/git-project-finder.sh"
source "$SCRIPT_DIR/lib/version-project-detector.sh"

if [[ $# -gt 1 ]]; then
  printf '❌ Usage: qwikgit tag [version]\n' >&2
  exit 1
fi

prepare_git_root || exit 1

if [[ -n "${1:-}" ]]; then
  TAG="$1"
  printf '🏷️ Using specified Git tag: %s\n' "$TAG"
else
  printf '🔍 Detecting project version...\n'

  VERSION="$(get_version)" || {
    printf '❌ Project version not found.\n' >&2
    exit 1
  }

  if [[ -z "$VERSION" ]]; then
    printf '❌ Project version is empty.\n' >&2
    exit 1
  fi

  TAG="v$VERSION"

  printf '✅ Project version detected: %s\n' "$VERSION"
  printf '🏷️ Generated Git tag: %s\n' "$TAG"
fi

if ! git check-ref-format "refs/tags/$TAG"; then
  printf '❌ Invalid Git tag: %s\n' "$TAG" >&2
  exit 1
fi

if git rev-parse -q --verify "refs/tags/$TAG" >/dev/null 2>&1; then
  printf '❌ Git tag already exists: %s\n' "$TAG" >&2
  exit 1
fi

git_commit_and_push "Release $TAG" || exit 1

printf '\n🏷️ Creating Git tag: %s\n' "$TAG"

if ! git tag "$TAG"; then
  printf '❌ Failed to create Git tag: %s\n' "$TAG" >&2
  exit 1
fi

printf '🚀 Pushing Git tag...\n'

if ! git push origin "refs/tags/$TAG"; then
  printf '❌ Failed to push Git tag: %s\n' "$TAG" >&2
  exit 1
fi

printf '\n✅ Release %s completed successfully.\n' "$TAG"
