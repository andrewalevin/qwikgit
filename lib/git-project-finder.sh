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

  printf '📁 Git repository: %s\n' "$GIT_ROOT"
}
