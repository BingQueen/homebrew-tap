cask "retromac" do
  version "0.6.1"
  sha256 "80b34d5ac9deaf65718202c5e1bfcc20959b4c89d84663810eb4a02d6f2bb65a"

  url "https://github.com/BingQueen/RetroMac/releases/download/v#{version}/RetroMac-#{version}-macOS.dmg",
      verified: "github.com/BingQueen/RetroMac/"
  name "RetroMac"
  desc "Native macOS retro game library & emulator frontend powered by ES-DE"
  homepage "https://github.com/BingQueen/RetroMac"

  livecheck do
    url :url
    strategy :github_latest
  end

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
end
