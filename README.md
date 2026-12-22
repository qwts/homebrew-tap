# homebrew-tap

Homebrew tap for installing [Freehand](https://github.com/microsoft/FreeHand) CLI and Desktop.

## Usage

```bash
brew tap qwts/tap
```

### Freehand CLI

```bash
brew install qwts/tap/freehand-cli
```

Installs the `freehand` CLI binary (from `freehand-ai`).

### Freehand Desktop

```bash
brew install --cask qwts/tap/freehand-desktop
```

Preview builds of Freehand Desktop are not notarized yet, so you can pass `--no-quarantine` during installation or run:

```bash
xattr -cr /Applications/Freehand.app
```
