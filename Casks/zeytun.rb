cask "zeytun" do
  version "0.2.4-beta"
  sha256 "d426f5742313b74630d7ef79879b567f76fb51ec801adf5c78f1382b92d31449"

  url "https://github.com/zeytun-labs/zeytun-app/releases/download/v#{version}/Zeytun_#{version}_aarch64.dmg"
  name "Zeytun"
  desc "Application-aware network routing client"
  homepage "https://zeytun-labs.github.io/"

  # Every release so far is a GitHub pre-release, which the github_releases
  # strategies skip, so read version tags instead.
  livecheck do
    url "https://github.com/zeytun-labs/zeytun-app.git"
    regex(/^v?(\d+(?:\.\d+)+(?:-[a-z0-9.]+)?)$/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Zeytun.app"

  uninstall quit: "com.zeytun.app"

  zap delete: "/Library/Application Support/Zeytun",
      trash:  [
        "~/Library/Application Support/com.zeytun.app",
        "~/Library/LaunchAgents/Zeytun.plist",
        "~/Library/WebKit/com.zeytun.app",
        "~/Library/WebKit/Zeytun",
      ]

  caveats <<~EOS
    Zeytun is not notarized by Apple yet, so macOS reports it as damaged
    until you clear the quarantine flag once:
      xattr -cr #{appdir}/Zeytun.app

    TUN mode asks for your administrator password once to install a
    root-owned core in /Library/Application Support/Zeytun.
    `brew uninstall --zap --cask zeytun` removes it too.
  EOS
end
