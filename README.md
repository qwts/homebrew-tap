# homebrew-tap

Homebrew tap for installing [Freehand](https://github.com/microsoft/FreeHand) CLI and Desktop.

## Usage

```bash
brew tap qwts/tap
```

### Freehand CLI

```bash
brew install freehand-cli
# or without tapping first:
brew install qwts/tap/freehand-cli
```

Installs the `freehand` CLI binary from prebuilt PyPI wheels (`freehand-ai`) with Homebrew's `python@3.15`, `pillow`, and `pydantic` (no source compilation required).

### Freehand Desktop

```bash
brew install --cask freehand-desktop
# or without tapping first:
brew install --cask qwts/tap/freehand-desktop
```

Installs `Freehand.app` from the official GitHub Release DMG. Preview builds are not notarized yet, so you can pass `--no-quarantine` during installation or run:

```bash
xattr -cr /Applications/Freehand.app
```
