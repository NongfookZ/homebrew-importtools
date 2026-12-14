cask "import-tools" do
  version "2.1.2"
  sha256 "b4fd8a6229ef2e9a637540b74ceb38e1b457c3c97094227af93841f3bd08092e"

  url "https://github.com/NongfookZ/homebrew-importtools/releases/download/v#{version}/IMPORT-TOOLs-#{version}.dmg"
  name "IMPORT-TOOLs"
  desc "Import camera cards into DaVinci Resolve: Media Pool, Timeline, proxy Render Queue"
  homepage "https://github.com/NongfookZ/homebrew-importtools"

  depends_on macos: :ventura

  app "IMPORT-TOOLs.app"

  # The app is ad-hoc signed (no Apple Developer ID), so clear the quarantine flag
  # to avoid the "unidentified developer" prompt on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/IMPORT-TOOLs.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/CardIngest",
    "~/Library/Preferences/com.nf.cardingest.plist",
    "~/Library/Saved Application State/com.nf.cardingest.savedState",
  ]

  caveats <<~EOS
    IMPORT-TOOLs talks to a running DaVinci Resolve Studio through its scripting API:
      Resolve > Preferences > General > External scripting using: Local
    It also needs Python 3 (Homebrew or the one from the Xcode command line tools).
  EOS
end
