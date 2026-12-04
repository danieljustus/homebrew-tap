cask "symaira-app" do
  version "0.17.0"
  sha256 "eb831773881edc1a89e1c4a8aca26dc250029b9b6dcfafb8672c224fddc2842b"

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
