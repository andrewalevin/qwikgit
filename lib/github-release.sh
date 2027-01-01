#!/usr/bin/env bash

github_require_cli() {
  if ! command -v gh >/dev/null 2>&1; then
    printf '❌ GitHub CLI (gh) is not installed.\n' >&2
    printf 'Install: https://cli.github.com/\n' >&2
    return 1
  fi
}

github_require_auth() {
  if ! gh auth status >/dev/null 2>&1; then
    printf '❌ GitHub CLI is not authenticated.\n' >&2
    printf 'Run: gh auth login\n' >&2
    return 1
  fi
}

github_create_release() {
  local TAG="$1"
  local RELEASE_TITLE="$2"

  if ! gh release create "$TAG" \
    --title "$RELEASE_TITLE" \
    --generate-notes; then
    printf '❌ Failed to create GitHub Release.\n' >&2
    return 1
  fi
}

github_create_release_if_needed() {
  local TAG="$1"
  local RELEASE_TITLE="$2"

  if gh release view "$TAG" >/dev/null 2>&1; then
    printf 'ℹ️ GitHub Release already exists.\n'
    return 0
  fi

  github_create_release "$TAG" "$RELEASE_TITLE"
}

github_create_release_view() {
  local TAG="$1"
  local RELEASE_TITLE="$2"

  printf '🚀 Create GitHub Release | 🏷 Tag: %s | 📦 Release: %s\n' "$TAG" "$RELEASE_TITLE"

  github_require_cli || return 1
  github_require_auth || return 1

  github_create_release_if_needed "$TAG" "$RELEASE_TITLE" || return 1

  printf '\n'
}