cask "import-tools" do
  version "2.13.0"
  sha256 "6361206651bf17ce39b5014cc8ff0070f265e756c4e275cd26de11cf9e546752"

  url "https://github.com/NongfookZ/homebrew-importtools/releases/download/v#{version}/Paddy-#{version}.dmg"
  name "Paddy"
  desc "Import camera cards into DaVinci Resolve: Media Pool, Timeline, proxy Render Queue"
  homepage "https://github.com/NongfookZ/homebrew-importtools"

  depends_on macos: :ventura

  app "Paddy.app"

  # The app is ad-hoc signed (no Apple Developer ID), so clear the quarantine flag
  # to avoid the "unidentified developer" prompt on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Paddy.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/CardIngest",
    "~/Library/Preferences/com.nf.cardingest.plist",
    "~/Library/Saved Application State/com.nf.cardingest.savedState",
  ]

  caveats <<~EOS
    Paddy talks to a running DaVinci Resolve Studio through its scripting API:
      Resolve > Preferences > General > External scripting using: Local
    It also needs Python 3 (Homebrew or the one from the Xcode command line tools).
  EOS
end
