# Nearo for Homebrew

Install Nearo on macOS 15 or later with [Homebrew](https://brew.sh/).

```sh
brew install --cask anwarulislam/tap/nearo
```

Homebrew selects the Apple Silicon or Intel disk image and installs Nearo in Applications. If macOS asks for approval when you first open Nearo, follow the [first-launch instructions](https://anwar.bd/nearo/#first-launch).

Nearo checks for updates in the app. To update through Homebrew, run `brew update` followed by `brew upgrade --cask --greedy nearo`. To uninstall, run `brew uninstall --cask nearo`.

The sync workflow checks the [latest stable release](https://github.com/anwarulislam/nearo/releases/latest) every six hours and pins each disk image by SHA-256. Maintainers can also run **Sync stable Nearo release** from the Actions tab after publishing.
