# QwikGit

Lightweight Git automation CLI written in Bash.

QwikGit automates common Git workflows with a minimal command interface. It provides two commands for committing, pushing changes, and creating versioned releases.

## Features

- Automatic Git repository detection.
- Stage all changes with `git add .`.
- Commit and push changes in one command.
- Automatic timestamp-based commit messages.
- Version-based Git releases with annotated commit messages.
- Automatic Git tag creation and publishing.

## Project Structure

```text
qwikgit/
├── bin/
│   ├── git-add-commit-push.sh
│   └── git-add-commit-push-tag-release.sh
├── lib/
│   ├── git.sh
│   └── version.sh
└── qwikgit.sh
```

### Components

| Path | Description |
|---|---|
| `qwikgit.sh` | Main CLI entry point and command dispatcher |
| `bin/git-add-commit-push.sh` | Commit and push workflow |
| `bin/git-add-commit-push-tag-release.sh` | Versioned release workflow |
| `lib/git.sh` | Git repository detection and Git operations |
| `lib/version.sh` | Project version detection |

## Commands

### `12` — Git Add, Commit & Push

Stages all changes, creates a commit, and pushes it to the configured remote.

```bash
qwikgit 12
```

Without a custom message, QwikGit generates a timestamp:

```text
2026-12-27 12:30:45
```

You can also provide a custom commit message:

```bash
qwikgit 12 Update README
qwikgit 12 Fix authentication logic
```

The command automatically searches for the Git repository in the current directory and its parent directories.

### `23` — Git Release

Creates a versioned Git release.

```bash
qwikgit 23
```

The command:

1. Detects the project version from `pyproject.toml`.
2. Creates a Git tag using the `vVERSION` format.
3. Commits all changes with the message `Release vVERSION`.
4. Pushes the commit.
5. Creates and pushes the release tag.

For example, with version `0.1.0`, the resulting tag is:

```text
v0.1.0
```

**Version detection:** The current implementation reads the version from the `[project].version` field in `pyproject.toml`. It requires Python 3.11 or newer.

## Requirements

- Bash
- Git
- Python 3.11+ (required for version detection in command `23`)

## Usage

Run QwikGit from any directory inside a Git repository:

```bash
./qwikgit.sh 12
./qwikgit.sh 12 Update project files
./qwikgit.sh 23
```

The CLI searches the current directory and its parent directories to locate the Git repository root.

## License

See [LICENSE](LICENSE).
