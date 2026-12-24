# Koda Homebrew Tap

Official Homebrew tap for [Koda](https://kodahq.cloud) desktop applications on macOS.

## Install

```bash
brew tap kodahq-cloud/tap

# Install Koda API
brew install --cask koda-api

# Install Koda DB
brew install --cask koda-db
```

Or install directly in one command:

```bash
brew install --cask kodahq-cloud/tap/koda-api
brew install --cask kodahq-cloud/tap/koda-db
```

## Upgrade

```bash
brew upgrade --cask koda-api
brew upgrade --cask koda-db
```

## Uninstall

```bash
brew uninstall --cask koda-api
brew uninstall --cask koda-db
```

> **Note:** Each cask removes the `com.apple.quarantine` extended attribute during `postflight` so the app opens without requiring manual Gatekeeper verification in System Settings.
