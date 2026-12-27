# 🍷 QwikGit — Git Automation for Homebrew 🍺

**QwikGit** is a lightweight Git automation CLI written in Bash.

Automate your everyday Git workflow with two simple commands: commit and push changes, or create and publish a Git release.

## 📦 Installation

Install QwikGit using Homebrew:

```bash
brew tap andrewalevin/qwikgit
brew install qwikgit
```

## 🚀 Usage

QwikGit provides two commands through a single CLI:

### 1️⃣ Commit & Push — `12`

Automatically stage, commit and push changes to the remote repository.

**Automatic commit message:**

```bash
qwikgit 12
```

Generates a timestamp as the commit message:

```text
2026-12-27 05:30:00
```

**Custom commit message:**

```bash
qwikgit 12 Update README
qwikgit 12 Add new Redis provider
qwikgit 12 Fix authentication bug
```

Custom messages can be provided without quotation marks.

### 2️⃣ Release — `23`

Automatically create and publish a Git release using the project version.

```bash
qwikgit 23
```

QwikGit performs the following operations:

1. 🔍 Finds the Git repository root.
2. 📋 Detects the project version from `pyproject.toml`.
3. 🏷️ Generates a Git tag using the `vVERSION` format.
4. 📦 Stages and commits changes with `Release vVERSION`.
5. 🚀 Pushes the commit to the remote repository.
6. 🏷️ Creates the Git tag.
7. ☁️ Pushes tags to the remote repository.

For example, if the project version is `0.1.0`, QwikGit creates:

```text
v0.1.0
```

## 🔄 Update

Update QwikGit to the latest available version:

```bash
brew update
brew upgrade qwikgit
```

## 🛠️ Developer Notes

### Publishing a new version

**1. Update the source repository**

Make the necessary changes in:

https://github.com/andrewalevin/qwikgit

**2. Create a Git release**

Publish a new version using a Git tag, for example:

```bash
git tag v0.1.1
git push origin v0.1.1
```

**3. Calculate the SHA256 checksum**

Download the release archive and calculate its checksum:

```bash
curl -L https://github.com/andrewalevin/qwikgit/archive/refs/tags/v0.1.1.tar.gz | shasum -a 256
```

**4. Update the Homebrew Formula**

Edit:

```text
Formula/qwikgit.rb
```

Update the release URL and SHA256 checksum.

**5. Test the Formula**

```bash
brew audit --strict --new --formula Formula/qwikgit.rb
brew reinstall --build-from-source ./Formula/qwikgit.rb
brew test qwikgit
```

**6. Publish the Formula**

```bash
git add .
git commit -m "Update QwikGit to v0.1.1"
git push origin main
```

## 📋 Requirements

- macOS or Linux
- Homebrew
- Git
- Bash
- Python 3.11+ for `pyproject.toml` version detection

## 🔗 Links

- [QwikGit Source Repository](https://github.com/andrewalevin/qwikgit)
- [Homebrew Tap](https://github.com/andrewalevin/homebrew-qwikgit)
- [Homebrew Documentation](https://docs.brew.sh/)

## 📄 License

MIT