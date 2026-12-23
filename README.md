# homebrew-tap

Homebrew tap for installing [Freehand](https://github.com/microsoft/FreeHand), [Magnitude](https://github.com/magnitudedev/magnitude), [Meta Muse](https://ai.meta.com/muse/), [ZCode CLI](https://github.com/zai-org/ZCode), and [MiniMax Code](https://code.minimax.io/about).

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

## ZCode

### ZCode CLI

```bash
brew install zcode-cli
# or without tapping first:
brew install qwts/tap/zcode-cli
```

Builds and installs the `zcode` CLI from [`zai-org/ZCode`](https://github.com/zai-org/ZCode) using `node@24` and `pnpm` (upstream does not publish standalone CLI binaries; pass `--HEAD` for `main`). For the ZCode desktop app, use `brew install --cask zcode`.

## MiniMax Code

### MiniMax Code CLI

```bash
brew install minimax-code-cli
# or without tapping first:
brew install qwts/tap/minimax-code-cli
```

Installs the `mcode` and `mcode-tools` CLIs from the official [`@minimax-ai/code`](https://www.npmjs.com/package/@minimax-ai/code) npm package using Homebrew's `node`.

### MiniMax Code Desktop

```bash
brew install --cask minimax-code-desktop
# or without tapping first:
brew install --cask qwts/tap/minimax-code-desktop
```

Installs `MiniMax Code.app` (macOS 12+ Monterey) from the official release DMGs (`arm64` and `x64`).
