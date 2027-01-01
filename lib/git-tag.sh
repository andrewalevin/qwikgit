#!/usr/bin/env bash

git_create_tag() {
  local TAG="$1"

  git tag "$TAG" || {
    printf '❌ Failed to create Git tag.\n' >&2
    return 1
  }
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

  git push origin "refs/tags/$TAG" || {
    printf '❌ Failed to push Git tag.\n'  >&2
    return 1
  }
}

git_push_tag_if_needed() {
  local TAG="$1"

  if git ls-remote --exit-code --tags origin "refs/tags/$TAG" >/dev/null 2>&1; then
    printf 'ℹ️ Git tag already pushed.\n'
    return 0
  fi

  git_push_tag "$TAG"
}

git_validate_tag() {
  local TAG="$1"

  if ! git check-ref-format "refs/tags/$TAG"; then
    printf '❌ Invalid Git tag.\n' >&2
    return 1
  fi
}


git_tag_and_push_view() {
  local TAG="$1"

  printf '🚀 Creating Git tag and pushing. | 🏷 tag: %s\n' "$TAG"

  git_validate_tag "$TAG" || exit 1

  git_create_tag_if_needed "$TAG" || return 1

  git_push_tag_if_needed "$TAG" || return 1

  printf '\n'
}