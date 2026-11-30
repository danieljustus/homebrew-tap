# typed: false
# frozen_string_literal: true

class Symeraseme < Formula
  desc "Automated GDPR/CCPA data broker removal CLI"
  homepage "https://github.com/danieljustus/symaira-eraseme"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.20.0/symeraseme_0.20.0_darwin_arm64.tar.gz"
      sha256 "402f6f482b641f8e69c7195b5232fa3a5fd337421867fd85f8e6fc6e0960fa64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.20.0/symeraseme_0.20.0_linux_arm64.tar.gz"
      sha256 "85122217f1c7cc9d51f1b46b960862f4fa85052495ab1edb8fbeacad5edb2356"
    else
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.20.0/symeraseme_0.20.0_linux_amd64.tar.gz"
      sha256 "e721ddc18204faf5f89f9888c9744c74ef339f80df3c42e62a9e8028beb8e7a1"
    end
  end

  def install
    bin.install "symeraseme"
  end

  test do
    system bin/"symeraseme", "version"
  end
end
