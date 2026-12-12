cask "symaira-app" do
  version "0.20.0"
  sha256 "4457edcc57f78ed2541479277b08a90b1cd920a03a36a29963851c4a998f5564"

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
