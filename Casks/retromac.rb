cask "retromac" do
  version "0.6.3"
  sha256 "7a4700d55dac10688c7ed09a91967af55d1f3acf1c64a0aff161922ed1187ef6"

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
