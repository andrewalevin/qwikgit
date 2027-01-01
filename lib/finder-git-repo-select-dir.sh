#!/usr/bin/env bash

find_git_root() {
  git rev-parse --show-toplevel 2>/dev/null
}

find_git_repo_select_dir() {
  local GIT_ROOT

  GIT_ROOT="$(find_git_root)" || {
    printf '❌ Git repository not found.\n' >&2
    return 1
  }

  cd "$GIT_ROOT" || {
    printf '❌ Cannot enter Git repository: %s\n' "$GIT_ROOT" >&2
    return 1
  }

  printf '🗂️ Git repository: %s\n\n' "$GIT_ROOT"
}
