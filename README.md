# Zeytun Homebrew tap

Homebrew cask for [Zeytun](https://zeytun-labs.github.io/), the application-aware network routing client.

```bash
brew tap zeytun-labs/tap
brew trust zeytun-labs/tap
brew install --cask zeytun
xattr -cr /Applications/Zeytun.app
```

Requires macOS on Apple Silicon.

Zeytun is not notarized by Apple, so it isn't in the official Homebrew cask repository, which only accepts apps that pass Gatekeeper, and macOS reports it as damaged until the quarantine flag is cleared with `xattr` (once per install or upgrade through Homebrew; in-app updates don't need it). Homebrew asks you to trust third-party taps before it runs their code; `brew trust` does that once.

Zeytun updates itself. To remove it along with its root-owned TUN core in `/Library/Application Support/Zeytun`:

```bash
brew uninstall --zap --cask zeytun
```

The cask is bumped automatically when a new Zeytun release is published.
