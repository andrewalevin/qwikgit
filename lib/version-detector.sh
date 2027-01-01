#!/usr/bin/env bash

get_version_from_version_file() {
  [[ -f "VERSION" ]] || return 1

  local VERSION
  VERSION="$(<VERSION)"
  VERSION="${VERSION#"${VERSION%%[![:space:]]*}"}"
  VERSION="${VERSION%"${VERSION##*[![:space:]]}"}"

  [[ -n "$VERSION" ]] || return 1

  printf '%s\n' "$VERSION"
}

get_version_from_pyproject() {
  [[ -f "pyproject.toml" ]] || return 1

  local PYTHON

  if command -v python3 >/dev/null 2>&1; then
    PYTHON="python3"
  elif command -v python >/dev/null 2>&1; then
    PYTHON="python"
  else
    return 1
  fi

  "$PYTHON" -c '
import tomllib

with open("pyproject.toml", "rb") as file:
    print(tomllib.load(file)["project"]["version"])
' 2>/dev/null
}





get_version() {
  local VERSION
  local PROVIDER

  local PROVIDERS=(
    get_version_from_version_file
    get_version_from_pyproject
  )

  for PROVIDER in "${PROVIDERS[@]}"; do
    VERSION="$("$PROVIDER")" || continue

    if [[ -n "$VERSION" ]]; then
      printf '%s\n' "$VERSION"
      return 0
    fi
  done

  printf '❌ Project version not found.\n'

  return 1
}
