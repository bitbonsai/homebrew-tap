cask "myarc" do
  version "2026.12.19.1"
  sha256 "a1b7a20ac4904a0fc4fa9f65724737ea22f172fa74da4abcbd77c396da97c5d4"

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

  caveats <<~EOS
    To let coding agents (Claude Code, Codex, Antigravity, Pi) drive myArc:
      myarc skill install
  EOS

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
