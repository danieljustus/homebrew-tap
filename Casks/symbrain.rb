cask "symbrain" do
  # Deprecated compatibility stub: the standalone Symaira Brain app was retired.
  # Keep the historical asset reference for existing installations; direct new
  # installs to the unified Symaira app instead of a rename mapping (cask
  # renames are one-to-one and the old bundle is not in the new DMG).
  version "0.16.1"
  sha256 "70338b1a3c33cac3718c071a5ddc25210c6f7650be7e2a01871c53eb03139278"

  url "https://github.com/danieljustus/symaira-brain/releases/download/v#{version}/Symaira-Brain-#{version}-macos.dmg"
  name "Symaira Brain"
  desc "Portable agent context gateway for vault, memory, and skills"
  homepage "https://github.com/danieljustus/symaira-brain"

  livecheck do
    url :url
    strategy :github_latest
  end

  disable! date: "2026-11-29", because: "retired standalone app; use danieljustus/tap/symaira-app",
           replacement_cask: "symaira-app"

  depends_on macos: :sonoma

  app "Symaira Brain.app"

  zap trash: [
    "~/Library/Application Support/Symaira Brain",
    "~/Library/Caches/com.symaira.brain",
    "~/Library/Preferences/com.symaira.brain.plist",
  ]
end
