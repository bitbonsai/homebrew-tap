cask "myarc" do
  version "2026.12.07.3"
  sha256 "bf846c4a5211d3de1ca84b6e1a2192c5463d9c7c23d2ebe4a76a60222a154a44"

  url "https://github.com/bitbonsai/myarc/releases/download/v#{version}/myArc-#{version}-arm64.dmg"
  name "myArc"
  desc "Arc-style browser on Chromium with Spaces, pinned tabs, and local workspaces"
  homepage "https://myarc.dev/"

  livecheck do
    url "https://myarc.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "myArc.app"
  binary "#{appdir}/myArc.app/Contents/Helpers/myarc"

  uninstall quit: "dev.myarc.browser"

  zap trash: [
    "~/Library/Application Support/myArc",
    "~/Library/Caches/dev.myarc.browser",
    "~/Library/Caches/myArc",
    "~/Library/HTTPStorages/dev.myarc.browser",
    "~/Library/Preferences/dev.myarc.browser.plist",
    "~/Library/Saved Application State/dev.myarc.browser.savedState",
  ]
end
