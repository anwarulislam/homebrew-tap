# Homebrew tap and Scoop bucket

## cli-uploader

[Upload to YouTube, Facebook Pages, Instagram Reels and TikTok drafts from the terminal](https://anwar.bd/cli-uploader/). The packages use the standalone executables from [GitHub Releases](https://github.com/anwarulislam/cli-uploader/releases/latest).

### macOS and Linux

```sh
brew install anwarulislam/tap/cli-uploader
```

If Homebrew requires approval, review [the formula](Formula/cli-uploader.rb) and run `brew trust --formula anwarulislam/tap/cli-uploader` first.

### Windows

```powershell
scoop bucket add anwarulislam https://github.com/anwarulislam/homebrew-tap
scoop install anwarulislam/cli-uploader
```

The **Sync stable cli-uploader release** workflow checks every six hours and supports manual dispatch. It requires four macOS and Linux tarballs and two Windows ZIP files and pins the GitHub SHA-256 digest of each download.

## Nearo for Homebrew

Install Nearo on macOS 15 or later with [Homebrew](https://brew.sh/).

```sh
brew install --cask anwarulislam/tap/nearo
```

Homebrew selects the Apple Silicon or Intel disk image and installs Nearo in Applications. If macOS asks for approval when you first open Nearo, follow the [first-launch instructions](https://anwar.bd/nearo/#first-launch).

Nearo checks for updates in the app. To update through Homebrew, run `brew update` followed by `brew upgrade --cask --greedy nearo`. To uninstall, run `brew uninstall --cask nearo`.

The sync workflow checks the [latest stable release](https://github.com/anwarulislam/nearo/releases/latest) every six hours and pins each disk image by SHA-256. Maintainers can also run **Sync stable Nearo release** from the Actions tab after publishing.
