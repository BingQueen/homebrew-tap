cask "retromac" do
  version "0.6.0"
  sha256 "5d9697a193e25ae03e5216f185c57fb3a88c40ef5db4b7777cb9322c875ba20d"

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
