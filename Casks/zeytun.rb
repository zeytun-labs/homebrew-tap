cask "zeytun" do
  version "0.2.0-beta"
  sha256 "f6896002957a4b700ebfc50411cde18e0b964adaa3197bee83058a06ad58a1a8"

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
