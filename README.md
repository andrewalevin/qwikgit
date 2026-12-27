# 🍷 QwikGit Core

**QwikGit** is a lightweight Bash-based Git automation CLI for simplifying everyday Git workflows.

It provides two commands:

- **Commit** — Add, Commit & Push.
- **Tag** — Add, Commit, Push & Tag.

## Features

- Simple command-line interface.
- Automatic commit and push workflow.
- Git tag and release workflow.
- Automatic project version detection.
- Support for explicitly specified Git tags.
- Short command aliases.
- No external dependencies beyond Bash and Git.

## Requirements

- Bash
- Git

## Installation

Clone the repository:

```bash
git clone https://github.com/andrewalevin/qwikgit-core.git
cd qwikgit-core
```

Make the entry point executable:

```bash
chmod +x qwikgit.sh
```

Run QwikGit:

```bash
./qwikgit.sh
```

## Usage

```bash
qwikgit [command] [arguments]
```

### Commands

| Command | Alias | Description |
|---|---|---|
| `commit` | `c` | Git Add, Commit & Push |
| `tag` | `t` | Git Add, Commit, Push & Tag |

### Commit

Add, commit and push Git changes.

```bash
qwikgit
qwikgit commit
qwikgit c
```

Provide a custom commit message:

```bash
qwikgit commit "Fix bug"
qwikgit c "Update README"
```

**Default behavior:** Running `qwikgit` without arguments executes the `commit` command.

### Tag

Add, commit, push and create a Git tag.

```bash
qwikgit tag
qwikgit t
```

By default, QwikGit automatically detects the project version and uses it to generate the Git tag with a `v` prefix.

For example, project version `0.1.2` produces:

```text
v0.1.2
```

You can also specify a tag explicitly:

```bash
qwikgit tag v0.1.2
qwikgit t v0.1.2
```

When an explicit tag is provided, automatic project version detection is skipped.

### Help

Display the command-line help:

```bash
qwikgit --help
qwikgit -h
```

## Project Structure

```text
qwikgit-core/
├── bin/
│   ├── git-add-commit-push.sh
│   └── git-add-commit-push-tag.sh
├── lib/
│   ├── git.sh
│   └── version.sh
├── qwikgit.sh
├── LICENSE
└── README.md
```

### Components

- `qwikgit.sh` — Main CLI entry point and command dispatcher.
- `bin/git-add-commit-push.sh` — Git Add, Commit & Push workflow.
- `bin/git-add-commit-push-tag.sh` — Git Add, Commit, Push & Tag workflow.
- `lib/git-project-finder.sh` — Shared Git functionality.
- `lib/version-project-detector.sh` — Project version detection.

## Architecture

QwikGit uses a simple dispatcher architecture.

```text
                 qwikgit.sh
                      |
              Command Dispatcher
                      |
             +--------+--------+
             |                 |
           commit              tag
             |                 |
             v                 v
      git-add-commit-     git-add-commit-
        push.sh           push-tag.sh
             |                 |
             +--------+--------+
                      |
                    lib/
```

The main entry point is responsible only for command routing. Each workflow handles its own arguments and execution logic.

## License

MIT License.

