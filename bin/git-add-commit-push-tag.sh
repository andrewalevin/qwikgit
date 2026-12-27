
#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$SCRIPT_DIR/lib/git.sh"
source "$SCRIPT_DIR/lib/version.sh"

prepare_git_root || exit 1

if [[ -n "${1:-}" ]]; then
  TAG="$1"
else
  VERSION="$(get_version)" || {
    echo "Error: Project version not found." >&2
    exit 1
  }

  if [[ -z "$VERSION" ]]; then
    echo "Error: Project version is empty." >&2
    exit 1
  fi

  TAG="v$VERSION"
fi

if ! git check-ref-format "refs/tags/$TAG"; then
  echo "Error: Invalid Git tag: $TAG" >&2
  exit 1
fi

if git rev-parse -q --verify "refs/tags/$TAG" >/dev/null 2>&1; then
  echo "Error: Tag already exists: $TAG" >&2
  exit 1
fi

git_commit_and_push "Release $TAG" || exit 1

git tag "$TAG" || exit 1
git push origin --tags || exit 1
