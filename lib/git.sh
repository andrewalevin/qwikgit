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
  GIT_ROOT="$(find_git_root)" || {
    echo "Error: Git repository not found." >&2
    return 1
  }

  cd "$GIT_ROOT" || {
    echo "Error: Cannot enter Git repository." >&2
    return 1
  }
}

git_commit_and_push() {
  local COMMIT_MESSAGE="$1"

  git add . || return 1

  if git diff --cached --quiet; then
    echo "Error: No changes to commit." >&2
    return 1
  fi

  git commit -m "$COMMIT_MESSAGE" || return 1
  git push || return 1
}
