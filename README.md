# BingQueen Homebrew Tap

Official Homebrew Cask tap for **[CartridgeBay](https://github.com/BingQueen/CartridgeBay)** and open-source macOS apps.

## Install CartridgeBay

```bash
brew install --cask BingQueen/tap/cartridgebay
```

> Requires **macOS 14.0 (Sonoma)+** (`arm64` / `x86_64` Universal). The cask automatically runs `xattr -cr` on `/Applications/CartridgeBay.app` for the ad-hoc signed community build.

## Update

```bash
brew update
brew upgrade --cask cartridgebay
```

## Uninstall

```bash
brew uninstall --cask cartridgebay
```

## Migrating from RetroMac

`RetroMac` has been renamed to **CartridgeBay** starting with `v0.8.0`. Existing users can migrate with:

```bash
brew uninstall --cask retromac
brew install --cask BingQueen/tap/cartridgebay
```
