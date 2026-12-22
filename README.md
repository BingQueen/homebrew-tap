# BingQueen Homebrew Tap

Official Homebrew Cask tap for **[RetroMac](https://github.com/BingQueen/RetroMac)** and open-source macOS apps.

## Install RetroMac

```bash
brew install --cask BingQueen/tap/retromac
```

> Requires **macOS 14.0 (Sonoma)+** (`arm64` / `x86_64` Universal). The cask automatically runs `xattr -cr` on `/Applications/RetroMac.app` for the ad-hoc signed community build.

## Update

```bash
brew update
brew upgrade --cask retromac
```

## Uninstall

```bash
brew uninstall --cask retromac
```
