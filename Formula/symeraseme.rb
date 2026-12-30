# typed: false
# frozen_string_literal: true

class Symeraseme < Formula
  desc "Automated GDPR/CCPA data broker removal CLI"
  homepage "https://github.com/danieljustus/symaira-eraseme"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.29.0/symeraseme_0.29.0_darwin_arm64.tar.gz"
      sha256 "36a773fe8f007053a45fc063b30c7eb5c0969dd71e8b2106b5747a6c465d3370"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.29.0/symeraseme_0.29.0_linux_arm64.tar.gz"
      sha256 "313d3f049e1135e8c7c0fc09f9c3f754bf00676d73baddb7cf6dcb2991eabfe3"
    else
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.29.0/symeraseme_0.29.0_linux_amd64.tar.gz"
      sha256 "2f04eafe709e7b2400751bf0a3519514a0df1d5f2adab30a54d6c06f04b1f847"
    end
  end

  def install
    bin.install "symeraseme"
  end

  test do
    system bin/"symeraseme", "version"
  end
end
