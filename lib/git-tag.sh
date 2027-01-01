#!/usr/bin/env bash

git_validate_tag() {
  local TAG="$1"

  if ! git check-ref-format "refs/tags/$TAG"; then
    printf '❌ Invalid Git tag.\n' >&2
    return 1
  fi
}

git_create_tag() {
  local TAG="$1"

  if ! git tag "$TAG"; then
    printf '❌ Failed to create Git tag.\n' >&2
    return 1
  fi
}

git_create_tag_if_needed() {
  local TAG="$1"

  if git rev-parse -q --verify "refs/tags/$TAG" >/dev/null 2>&1; then
    printf 'ℹ️ Git tag already exists.\n'
    return 0
  fi

  git_create_tag "$TAG"
}

git_push_tag() {
  local TAG="$1"

  if ! git push origin "refs/tags/$TAG"; then
    printf '❌ Failed to push Git tag.\n' >&2
    return 1
  fi
}

git_push_tag_if_needed() {
  local TAG="$1"
  local REMOTE_TAG

  REMOTE_TAG="$(git ls-remote --tags origin "refs/tags/$TAG")" || {
    printf '❌ Failed to check remote Git tag.\n' >&2
    return 1
  }

  if [[ -n "$REMOTE_TAG" ]]; then
    printf 'ℹ️ Git tag already pushed.\n'
    return 0
  fi

  git_push_tag "$TAG"
}

git_tag_and_push_view() {
  local TAG="$1"

  printf '🚀 Create and push Git tag | 🏷 Tag: %s\n' "$TAG"

  git_validate_tag "$TAG" || return 1
  git_create_tag_if_needed "$TAG" || return 1
  git_push_tag_if_needed "$TAG" || return 1

  printf '\n'
}
