#!/usr/bin/env bash

github_create_release() {
  local TAG="$1"
  local RELEASE_TITLE="$2"

  if ! command -v gh >/dev/null 2>&1; then
    printf '❌ GitHub CLI (gh) is not installed.\n' >&2
    printf 'Install: https://cli.github.com/\n' >&2
    return 1
  fi

  if ! gh auth status >/dev/null 2>&1; then
    printf '❌ GitHub CLI is not authenticated.\n' >&2
    printf 'Run: gh auth login\n' >&2
    return 1
  fi

  if gh release view "$TAG" >/dev/null 2>&1; then
    printf '❌ GitHub Release already exists: %s\n' "$TAG" >&2
    return 1
  fi

  printf '\n🚀 Creating GitHub Release...\n'
  printf '🏷️ Tag: %s\n' "$TAG"
  printf '📦 Title: %s\n' "$RELEASE_TITLE"

  gh release create "$TAG" \
    --title "$RELEASE_TITLE" \
    --generate-notes || {
      printf '❌ Failed to create GitHub Release.\n' >&2
      return 1
    }

  printf '\n✅ GitHub Release created successfully: %s\n' "$TAG"
}
