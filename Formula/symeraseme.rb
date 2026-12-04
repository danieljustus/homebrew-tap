# typed: false
# frozen_string_literal: true

class Symeraseme < Formula
  desc "Automated GDPR/CCPA data broker removal CLI"
  homepage "https://github.com/danieljustus/symaira-eraseme"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.24.0/symeraseme_0.24.0_darwin_arm64.tar.gz"
      sha256 "2a4b50e163a742b14e44d49a879261225b509cee643ac2d3eb69ce6042073d5e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.24.0/symeraseme_0.24.0_linux_arm64.tar.gz"
      sha256 "2d17ce4f597ad287a919b577189e86978b47271b42b12e846c6fbb7cfd1a5ba6"
    else
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.24.0/symeraseme_0.24.0_linux_amd64.tar.gz"
      sha256 "9241a240789402502c9af4b72f200b9c1b89ace4bca8dc2c03efb045ee5c2c59"
    end
  end

  def install
    bin.install "symeraseme"
  end

  test do
    system bin/"symeraseme", "version"
  end
end
