
# 🍷 QwikGit Core

QwikGit is a lightweight Bash-based Git automation CLI for simplifying everyday Git workflows and GitHub releases.

## Features

- Automatic Git Add, Commit & Push.
- Git tag creation and publishing.
- GitHub Release creation.
- Automatic project version detection.
- Custom Git tags and release titles.
- Smart handling of repositories without pending changes.
- Short command aliases.

## Requirements

- Bash
- Git
- GitHub CLI (`gh`) — required only for GitHub Releases.

## Installation

Clone the repository:

```bash
git clone https://github.com/andrewalevin/qwikgit-core.git
cd qwikgit-core
chmod +x qwikgit.sh bin/*.sh
```

Authenticate GitHub CLI for release functionality:

```bash
gh auth login
```

## APT Installation

On Debian, Ubuntu, and Raspberry Pi OS:

```bash
curl -fsSL https://andrewalevin.github.io/apt-qwikgit/key.gpg \
  | sudo gpg --dearmor -o /usr/share/keyrings/apt-qwikgit.gpg

echo "deb [signed-by=/usr/share/keyrings/apt-qwikgit.gpg] https://andrewalevin.github.io/apt-qwikgit stable main" \
  | sudo tee /etc/apt/sources.list.d/qwikgit.list

sudo apt update
sudo apt install qwikgit
```

## Usage

### Commit

Add, commit and push changes.

```bash
qwikgit
qwikgit commit
qwikgit c
```

Custom commit message:

```bash
qwikgit commit "Fix bug"
```

### Tag

Add, commit, push and create a Git tag.

```bash
qwikgit tag
qwikgit t
```

Specify a version:

```bash
qwikgit tag v1.2.3
```

If there are no changes or pending commits, QwikGit skips those operations and continues with tag creation.

### Release

Create and publish a complete GitHub Release.

```bash
qwikgit release
qwikgit r
```

Specify a version:

```bash
qwikgit release v1.2.3
```

Specify a custom release title:

```bash
qwikgit release v1.2.3 --title "QwikGit 1.2.3"
```

By default, the release title is identical to the Git tag.

The release workflow:

1. Stages changes.
2. Creates a commit if necessary.
3. Pushes pending commits.
4. Creates a Git tag.
5. Pushes the tag to origin.
6. Creates a GitHub Release with generated release notes.

## Version Detection

QwikGit automatically detects the project version from:

1. `VERSION`
2. `pyproject.toml`

The detected version is prefixed with `v` when creating a tag.

## Project Structure

```text
qwikgit-core/
├── bin/
│   ├── git-add-commit-push.sh
│   ├── git-add-commit-push-tag.sh
│   └── git-add-commit-push-release.sh
├── lib/
│   ├── git-repo-finder.sh
│   ├── git-workflow.sh
│   ├── github-release.sh
│   └── version-project-detector.sh
├── qwikgit.sh
├── LICENSE
└── README.md
```

## License

MIT License.



