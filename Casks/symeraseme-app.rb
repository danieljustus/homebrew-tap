# frozen_string_literal: true

cask "symeraseme-app" do
  version "0.29.0"
  sha256 "298f5963e20090597b090500e614cecc83c63972f23a5fdccd582d84f5e9a9d7"

  url "https://github.com/danieljustus/symaira-eraseme/releases/download/v#{version}/Symaira-EraseMe-#{version}-macos.dmg"
  name "Symaira EraseMe"
  desc "Automated data-broker removal"
  homepage "https://github.com/danieljustus/symaira-eraseme"

  livecheck do
    url :url
    strategy :github_latest
  end

  # App only: the `symeraseme` command line stays with the formula of the same
  # name, so this cask does not link the copy inside the bundle. Apple Silicon
  # only: Intel is not a supported platform.
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Symaira EraseMe.app"

  # The removal history and configuration under ~/.local/share/symeraseme and
  # ~/.config/symeraseme are shared with the command line and are not zapped.
  zap trash: [
    "~/Library/Caches/com.symaira.eraseme",
    "~/Library/Preferences/com.symaira.eraseme.plist",
    "~/Library/Saved Application State/com.symaira.eraseme.savedState",
  ]
end
