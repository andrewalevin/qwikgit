
#!/usr/bin/env bash

git_stage_changes() {
  if ! git add .; then
    printf '❌ Failed to stage changes.\n' >&2
    return 1
  fi
}

git_commit_if_needed() {
  local COMMIT_MESSAGE="$1"

  if git diff --cached --quiet; then
    printf 'ℹ️ No changes to commit. Skipping commit.\n'
    return 0
  fi

  printf '📝 Creating Git commit...\n'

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

  printf '🚀 Pushing %s pending commit(s)...\n' "$PENDING_COMMITS"

  git push || {
    printf '❌ Failed to push changes.\n' >&2
    return 1
  }
}

git_create_tag() {
  local TAG="$1"

  printf '🏷️ Creating Git tag: %s\n' "$TAG"

  git tag "$TAG" || {
    printf '❌ Failed to create Git tag: %s\n' "$TAG" >&2
    return 1
  }
}

git_push_tag() {
  local TAG="$1"

  printf '🚀 Pushing Git tag: %s\n' "$TAG"

  git push origin "refs/tags/$TAG" || {
    printf '❌ Failed to push Git tag: %s\n' "$TAG" >&2
    return 1
  }
}

git_commit_and_push() {
  local COMMIT_MESSAGE="$1"

  git_stage_changes || return 1

  if git diff --cached --quiet; then
    printf '❌ No changes to commit.\n' >&2
    return 1
  fi

  git_commit_if_needed "$COMMIT_MESSAGE" || return 1
  git_push_if_needed || return 1

  printf '✅ Commit and push completed successfully.\n'
}
