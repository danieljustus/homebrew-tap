# frozen_string_literal: true

# Written by scripts/homebrew-tap.sh in danieljustus/symaira-soundworks. DO NOT EDIT.
cask "symsoundworks" do
  version "0.6.0"
  sha256 "6913dc841821754df06bf349f13645e4d1abbcf9574626d2d442e4ae484ffd3b"

  url "https://github.com/danieljustus/symaira-soundworks/releases/download/v#{version}/Symaira-Soundworks-#{version}.dmg"
  name "Symaira Soundworks"
  desc "Local text-to-speech, voice library and audio production"
  homepage "https://github.com/danieljustus/symaira-soundworks"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The cask is the app and the command line: it links the `symsound` inside the app bundle,
  # which finds its worker next to itself. The formula `symsound` installs the command line
  # alone; installing both fails at the link step. Apple Silicon only.
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Symaira Soundworks.app"
  binary "#{appdir}/Symaira Soundworks.app/Contents/Resources/symsound"

  # The voice library under ~/.config/symsound is user data and is not zapped.
  zap trash: [
    "~/Library/Caches/com.symaira.soundworks",
    "~/Library/Preferences/com.symaira.soundworks.plist",
    "~/Library/Saved Application State/com.symaira.soundworks.savedState",
  ]
end
