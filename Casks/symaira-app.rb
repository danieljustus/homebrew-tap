cask "symaira-app" do
  version "0.19.0"
  sha256 "5fee61a6afa91f154d61304cbf19cb49391a2203dcad17a970d529f8255d9d6d"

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
