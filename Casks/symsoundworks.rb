# frozen_string_literal: true

cask "symsoundworks" do
  version "0.3.0"
  sha256 "d16c0f1c628adef86aa6c4f8a5a6f7c4f8f0dd14c6002b7d00d46671c0fd59ef"

  url "https://github.com/danieljustus/symaira-soundworks/releases/download/v#{version}/Symaira-Soundworks-#{version}.dmg"
  name "Symaira Soundworks"
  desc "Local text-to-speech, voice library and audio production"
  homepage "https://github.com/danieljustus/symaira-soundworks"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app bundles the `symsound` command line; no formula ships it, so the
  # cask links it. Apple Silicon only.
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
