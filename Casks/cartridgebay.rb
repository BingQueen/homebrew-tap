cask "cartridgebay" do
  version "0.8.0"
  sha256 "c40ac21ee05ce5ea084e38c115a6bec6b843c391f3d44f701738f01879fa7407"

  url "https://github.com/BingQueen/CartridgeBay/releases/download/v#{version}/CartridgeBay-#{version}-macOS.dmg",
      verified: "github.com/BingQueen/CartridgeBay/"
  name "CartridgeBay"
  desc "Native macOS retro game library & emulator frontend powered by ES-DE"
  homepage "https://github.com/BingQueen/CartridgeBay"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "CartridgeBay.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/CartridgeBay.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/CartridgeBay",
    "~/Library/Preferences/dev.cartridgebay.app.plist",
    "~/Library/Saved Application State/dev.cartridgebay.app.savedState",
  ]
end
