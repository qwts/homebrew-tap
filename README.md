# homebrew-tap

Homebrew tap for installing [Freehand](https://github.com/microsoft/FreeHand), [Magnitude](https://github.com/magnitudedev/magnitude), and [Meta Muse](https://ai.meta.com/muse/).

## Usage

```bash
brew tap qwts/tap
```

## Freehand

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

## Magnitude

### Magnitude CLI (headless / CLI-only)

```bash
brew install magnitude-cli
# or without tapping first:
brew install qwts/tap/magnitude-cli
```

Installs the standalone `magnitude` CLI and local inference service from official prebuilt GitHub Release archives (macOS 15+ Sequoia and Linux; no source compilation required).

### Magnitude Desktop

```bash
brew install --cask magnitude-desktop
# or without tapping first:
brew install --cask qwts/tap/magnitude-desktop
```

Installs `Magnitude.app` (signed and notarized, macOS 15+ Sequoia) and links its bundled `magnitude` CLI binary. Note: `magnitude-desktop` includes the `magnitude` CLI, so install either `magnitude-cli` or `magnitude-desktop` (not both).

## Meta Muse

```bash
brew install --cask meta-muse
# or without tapping first:
brew install --cask qwts/tap/meta-muse
```

Installs `Muse.app` (macOS 15+ Sequoia) by resolving the current signed macOS DMG download URL dynamically from the JSON payload on `https://ai.meta.com/muse/download/`.
