# typed: false
# frozen_string_literal: true

class Symeraseme < Formula
  desc "Automated GDPR/CCPA data broker removal CLI"
  homepage "https://github.com/danieljustus/symaira-eraseme"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.25.0/symeraseme_0.25.0_darwin_arm64.tar.gz"
      sha256 "37198b5725d62b2cd66c9ce38ac50ddf15eda25ff92a5ae434678c8fa8f0e4d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.25.0/symeraseme_0.25.0_linux_arm64.tar.gz"
      sha256 "15f5e5eaa177d6450e37fb184c79faf3b15bcdc1ffc075c08209418deb219a88"
    else
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.25.0/symeraseme_0.25.0_linux_amd64.tar.gz"
      sha256 "cc4d88cdda4e34da4c0b999cd72db509d86faa241886540b90285bed46198ccd"
    end
  end

  def install
    bin.install "symeraseme"
  end

  test do
    system bin/"symeraseme", "version"
  end
end
