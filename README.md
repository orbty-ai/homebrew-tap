# Orbty Homebrew tap

Homebrew casks for [Orbty](https://orbty.io) apps.

## Install Mi

```sh
brew install --cask orbty-network/tap/mi
```

Mi is an AI assistant for meeting notes, dictation, and agent work on macOS.
Source: [orbty-network/os-orbty-mi](https://github.com/orbty-network/os-orbty-mi).

The app updates itself, so `brew upgrade` is rarely needed. The cask version is
bumped automatically by the Orbty-mi release pipeline.

## Local cleanup

Run `make clean` to remove only local caches, temporary directories, logs, and
macOS metadata. Preview the operation with `make clean DRY_RUN=1`. The cleanup
never removes cask definitions or Git metadata.
