
#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$SCRIPT_DIR/lib/git-project-finder.sh"
source "$SCRIPT_DIR/lib/version-project-detector.sh"
source "$SCRIPT_DIR/lib/git-workflow.sh"
source "$SCRIPT_DIR/lib/git-add-commit-push-tag-release.sh"

[[ "${1:-}" != "-h" && "${1:-}" != "--help" ]] || {
  echo "Usage: qwikgit release [version] [--title TITLE]"
  exit 0
}

TAG="${1:-}"
RELEASE_TITLE="${3:-}"

prepare_git_root || exit 1

if [[ -z "$TAG" ]]; then
  TAG="v$(get_version)" || exit 1
fi

[[ -n "$TAG" ]] || {
  echo "❌ Project version not found." >&2
  exit 1
}

if [[ "${2:-}" == "--title" && -z "$RELEASE_TITLE" ]]; then
  echo "❌ Missing release title." >&2
  exit 1
fi

if [[ -n "${2:-}" && "${2:-}" != "--title" ]]; then
  echo "❌ Unknown argument: $2" >&2
  exit 1
fi

if [[ -n "${4:-}" ]]; then
  echo "❌ Too many arguments." >&2
  exit 1
fi

git check-ref-format "refs/tags/$TAG" || {
  echo "❌ Invalid Git tag: $TAG" >&2
  exit 1
}

RELEASE_TITLE="${RELEASE_TITLE:-$TAG}"

git rev-parse -q --verify "refs/tags/$TAG" >/dev/null 2>&1 && {
  echo "❌ Git tag already exists: $TAG" >&2
  exit 1
}

git_prepare_release "Release $TAG"

git tag "$TAG"
git push origin "refs/tags/$TAG"

github_create_release "$TAG" "$RELEASE_TITLE"

printf '\n✅ Release completed: %s\n' "$TAG"
