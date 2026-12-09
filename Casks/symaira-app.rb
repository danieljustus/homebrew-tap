cask "symaira-app" do
  version "0.18.0"
  sha256 "5d90cc91e3b972be48f9aec0640d001e042aa86076bb324509c5ee7e74da01bf"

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
