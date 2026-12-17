cask "paddy" do
  version "2.20.14"
  sha256 "83ad7e623c23665db73d749a770a85f25362415fbd9c44c621971d538cd315c3"

  url "https://github.com/NongfookZ/homebrew-paddy/releases/download/v#{version}/Paddy-#{version}.dmg"
  name "Paddy"
  desc "Import camera cards into DaVinci Resolve with Timeline and proxy renders"
  homepage "https://github.com/NongfookZ/homebrew-paddy"

  depends_on macos: :ventura

  app "Paddy.app"

  # The app is ad-hoc signed (no Apple Developer ID), so clear the quarantine flag
  # to avoid the "unidentified developer" prompt on first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Paddy.app"],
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
