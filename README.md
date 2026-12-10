# Qwegn Homebrew Tap

Official [Homebrew](https://brew.sh) tap for [**Qwegn**](https://qwegn.app/) — a from-scratch Apple Silicon LLM, VLM, and System-1 inference engine in Swift 6.2 and Metal 4.

## Install

```bash
brew install --cask qwegnai/tap/qwegn
```

> On Homebrew 7+, trust the tap first if prompted (`brew tap qwegnai/tap && brew trust qwegnai/tap`).

This installs `/Applications/Qwegn.app` (signed and Apple-notarized) and links the `qwg` CLI into your Homebrew `PATH` (`/opt/homebrew/bin/qwg`).

## Upgrade & Uninstall

```bash
# Upgrade to the latest release
brew upgrade --cask --greedy qwegn

# Uninstall Qwegn.app and the qwg symlink (preserves downloaded models in ~/.qwg)
brew uninstall --cask qwegn
```

## Requirements

- Apple Silicon Mac (`M1`–`M5+`)
- macOS 26.2+ (Tahoe)

## Links

- Website: https://qwegn.app
- Source & Releases: https://github.com/qwegnai/qwegn
- Models: https://huggingface.co/qwegnai
