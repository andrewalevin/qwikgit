#!/usr/bin/env bash

find_git_root() {
  local DIR="$PWD"

  while true; do
    if [[ -e "$DIR/.git" ]]; then
      printf '%s\n' "$DIR"
      return 0
    fi

    [[ "$DIR" == "/" ]] && break

    DIR="$(dirname "$DIR")"
  done

  return 1
}

prepare_git_root() {
  local GIT_ROOT

  printf '🔍 Searching for Git repository...\n'

  GIT_ROOT="$(find_git_root)" || {
    printf '❌ Git repository not found.\n' >&2
    return 1
  }

  cd "$GIT_ROOT" || {
    printf '❌ Cannot enter Git repository: %s\n' "$GIT_ROOT" >&2
    return 1
  }

  printf '✅ Git repository: %s\n' "$GIT_ROOT"
}

git_commit_and_push() {
  local COMMIT_MESSAGE="$1"

  printf '\n📦 Staging changes...\n'

  if ! git add .; then
    printf '❌ Failed to stage changes.\n' >&2
    return 1
  fi

  if git diff --cached --quiet; then
    printf '❌ No changes to commit.\n' >&2
    return 1
  fi

  printf '📝 Creating commit...\n'

  if ! git commit -m "$COMMIT_MESSAGE"; then
    printf '❌ Failed to create commit.\n' >&2
    return 1
  fi

  printf '🚀 Pushing changes...\n'

  if ! git push; then
    printf '❌ Failed to push changes.\n' >&2
    return 1
  fi

  printf '✅ Commit and push completed successfully.\n'
}
