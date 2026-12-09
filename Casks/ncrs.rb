cask "ncrs" do
  version "2.0.3"

  # Both hashes, because Homebrew picks by the machine it runs on: a cask with
  # only one sha256 fails on the other architecture.
  sha256 arm:   "fa9bd0b44b83a61762a369ee3696186ea3e15e270fbbfd55013bcdb907badd24",
         intel: "129b136f232c6b3852b3d965eeefb51e204e65423c7731ecd3e17bf44ccbd97c"

  # Homebrew's vocabulary is arm/intel; the release names the files after the
  # Rust target triple.
  arch arm: "aarch64", intel: "x86_64"

  url "https://github.com/CosmicDriftGameStudio/ncrs/releases/download/v#{version}/ncrs-#{arch}-apple-darwin.app.zip"
  name "ncrs"
  desc "Keyboard-first dual-panel file manager with Git, SFTP and AI filing"
  homepage "https://github.com/CosmicDriftGameStudio/ncrs"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "ncrs.app"
  # The command-line entry point is the bundle's own binary, so `ncrs` in a
  # terminal and the app in the Dock are the same signed executable.
  binary "#{appdir}/ncrs.app/Contents/MacOS/ncrs"

  zap trash: [
    "~/.config/ncrs",
    "~/Library/Application Support/ncrs",
  ]
end
