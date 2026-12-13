cask "symaira-app" do
  version "0.21.0"
  sha256 "5351056634d631df2e9bd0d57da6d5131e70c6a4d009a53e29a7f57006d172ea"

  url "https://github.com/danieljustus/symaira/releases/download/v#{version}/Symaira-#{version}-macos.dmg"
  name "Symaira"
  desc "Local-first markdown vault workspace"
  homepage "https://github.com/danieljustus/symaira"

  livecheck do
    url "https://github.com/danieljustus/symaira/releases/latest"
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
