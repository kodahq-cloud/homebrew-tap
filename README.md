# Koda Homebrew Tap

Official Homebrew tap for [Koda](https://kodahq.cloud) desktop applications on macOS.

## Install

```bash
brew tap kodahq-cloud/tap

# Install Koda API
brew install --cask koda-api

# Install Koda DB
brew install --cask koda-db

# Install Koda Term
brew install --cask koda-term
```

Or install directly in one command:

```bash
brew install --cask kodahq-cloud/tap/koda-api
brew install --cask kodahq-cloud/tap/koda-db
brew install --cask kodahq-cloud/tap/koda-term
```

## Upgrade

```bash
brew upgrade --cask koda-api
brew upgrade --cask koda-db
brew upgrade --cask koda-term
```

## Uninstall

```bash
brew uninstall --cask koda-api
brew uninstall --cask koda-db
brew uninstall --cask koda-term
```

> **Note:** Each cask removes the `com.apple.quarantine` extended attribute during `postflight` so the app opens without requiring manual Gatekeeper verification in System Settings.
