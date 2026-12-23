cask "retromac" do
  version "0.7.0"
  sha256 "57e60a459f63c64224de442c021237bb490f15dc16a31111571c7371994f9949"

  url "https://github.com/BingQueen/CartridgeBay/releases/download/v#{version}/RetroMac-#{version}-macOS.dmg",
      verified: "github.com/BingQueen/CartridgeBay/"
  name "RetroMac"
  desc "Renamed to CartridgeBay — native macOS retro game library & emulator frontend powered by ES-DE"
  homepage "https://github.com/BingQueen/CartridgeBay"

  deprecate! date: "2026-12-23",
             because: "has been renamed to CartridgeBay. Please migrate with: brew uninstall --cask retromac && brew install --cask BingQueen/tap/cartridgebay"

  depends_on macos: ">= :sonoma"

  app "RetroMac.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/RetroMac.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/RetroMac",
    "~/Library/Preferences/dev.retromac.app.plist",
    "~/Library/Saved Application State/dev.retromac.app.savedState",
  ]

  caveats <<~EOS
    RetroMac has been renamed to CartridgeBay (v0.8.0+).
    Please migrate to the new cask:

      brew uninstall --cask retromac
      brew install --cask BingQueen/tap/cartridgebay
  EOS
end
