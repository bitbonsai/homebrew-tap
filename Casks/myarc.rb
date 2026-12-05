cask "myarc" do
  version "2026.12.05.2"
  sha256 "ad036cde33c70a0383a07b0333650445dd010da18e447ef3d8c7daeb55315442"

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
