cask "cartridgebay" do
  version "0.8.0"
  sha256 "cd18388357a5ab666ac36df5bec44a273353481b8b70ef3d4793d7df1d09d277"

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
