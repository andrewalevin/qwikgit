#!/usr/bin/env bash

set -Eeuo pipefail

git_pull() {
  if ! git pull; then
    printf '❌ Failed to pull changes.\n' >&2
    return 1
  fi
}

git_pull_view() {
  printf '🚀 Pull changes from remote repository\n\n'

  git_pull || return 1

  printf '\n'
}