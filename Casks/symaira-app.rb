cask "symaira-app" do
  version "0.22.0"
  sha256 "dc24652153b4205dbcc9cb6d6a384b5f437b493d1e690093e095f7832c6e4b13"

  url "https://github.com/danieljustus/symaira-legacy/releases/download/v#{version}/Symaira-#{version}-macos.dmg"
  name "Symaira"
  desc "Local-first markdown vault workspace"
  homepage "https://github.com/danieljustus/symaira-legacy"

  livecheck do
    url "https://github.com/danieljustus/symaira-legacy/releases/latest"
    strategy :header_match
    regex(/Symaira-(\d+(?:\.\d+)*)-macos\.dmg/i)
  end

  depends_on macos: :sequoia

  app "Symaira.app"

  zap trash: [
    "~/Library/Application Support/Symaira",
    "~/Library/Caches/com.symaira",
    "~/Library/Preferences/com.symaira.plist",
  ]
end
