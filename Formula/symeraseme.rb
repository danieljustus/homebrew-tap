# typed: false
# frozen_string_literal: true

class Symeraseme < Formula
  desc "Automated GDPR/CCPA data broker removal CLI"
  homepage "https://github.com/danieljustus/symaira-eraseme"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.23.0/symeraseme_0.23.0_darwin_arm64.tar.gz"
      sha256 "dd98a525ba0c76fad4e4dd6c244513d26101b09b98c3425e36f0842a4f2f0f9f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.23.0/symeraseme_0.23.0_linux_arm64.tar.gz"
      sha256 "c6462e65791764aba16a6d5be7bb492dd96c3d2f484ff6ff62f408391525024c"
    else
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.23.0/symeraseme_0.23.0_linux_amd64.tar.gz"
      sha256 "01c93041babe03e526ee7c65858fb4a9ba86908346b020e62b7553dc4f730afd"
    end
  end

  def install
    bin.install "symeraseme"
  end

  test do
    system bin/"symeraseme", "version"
  end
end
