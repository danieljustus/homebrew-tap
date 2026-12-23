# typed: false
# frozen_string_literal: true

class Symeraseme < Formula
  desc "Automated GDPR/CCPA data broker removal CLI"
  homepage "https://github.com/danieljustus/symaira-eraseme"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.27.0/symeraseme_0.27.0_darwin_arm64.tar.gz"
      sha256 "b9657b10ca8ecdd562814991b09db9ea5012df5b6933a2a081772f85decf7b83"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.27.0/symeraseme_0.27.0_linux_arm64.tar.gz"
      sha256 "bf758518db0c1ec447629a19c4f2e4ee149535b1fad92d316f99050292387dae"
    else
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.27.0/symeraseme_0.27.0_linux_amd64.tar.gz"
      sha256 "98d5f99d255a452ceddcb38691702c1f2455e24c0a30269fa9e10a7cd57b04e3"
    end
  end

  def install
    bin.install "symeraseme"
  end

  test do
    system bin/"symeraseme", "version"
  end
end
