#!/usr/bin/env bash

git_add_changes() {
  if ! git add .; then
    printf '❌ Failed to add changes.\n' >&2
    return 1
  fi
}

git_commit_if_needed() {
  local COMMIT_MESSAGE="$1"

  if git diff --cached --quiet; then
    printf 'ℹ️ No changes to commit. Skipping commit.\n'
    return 0
  fi

  if ! git commit -m "$COMMIT_MESSAGE"; then
    printf '❌ Failed to create commit.\n' >&2
    return 1
  fi
}

git_push_if_needed() {
  local UPSTREAM
  local PENDING_COMMITS

  UPSTREAM="$(git rev-parse --abbrev-ref --symbolic-full-name '@{upstream}' 2>/dev/null || true)"

  if [[ -z "$UPSTREAM" ]]; then
    printf '🚀 No upstream configured. Pushing current branch...\n'

    git push || {
      printf '❌ Failed to push changes.\n' >&2
      return 1
    }

    return 0
  fi

  PENDING_COMMITS="$(git rev-list --count "$UPSTREAM"..HEAD)" || {
    printf '❌ Failed to inspect pending commits.\n' >&2
    return 1
  }

  if [[ "$PENDING_COMMITS" -eq 0 ]]; then
    printf 'ℹ️ No pending commits. Skipping push.\n'
    return 0
  fi

  git push || {
    printf '❌ Failed to push changes.\n' >&2
    return 1
  }
}



git_add_commit_and_push_view() {
  local COMMIT="$1"
  printf '🚀 Add, commit and push: 🏷 Commit: %s\n' "$COMMIT"
  git_add_changes || return 1
  printf '\n'

  git_commit_if_needed "$COMMIT" || return 1
  printf '\n'

  git_push_if_needed || return 1
  printf '\n\n'
}