cask "myarc" do
  version "2026.12.19.2"
  sha256 "d3ddfcefca23447dbfba1f129a70b8290f93dd0e2c43ddcc885ed47612548f39"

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
