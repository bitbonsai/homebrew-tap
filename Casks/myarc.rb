cask "myarc" do
  version "2026.11.27"
  sha256 "01e13c36f3f231a19a47d4395f02919d9d273e4e9cd47c27fccc02c544aa6c5b"

  url "https://github.com/bitbonsai/myarc/releases/download/v#{version}/myArc-#{version}-arm64.dmg",
      verified: "github.com/bitbonsai/myarc/"
  name "myArc"
  desc "Arc-style browser on Chromium with Spaces, pinned tabs, and local workspaces"
  homepage "https://myarc.dev/"

  livecheck do
    url "https://myarc.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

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
