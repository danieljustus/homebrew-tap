# typed: false
# frozen_string_literal: true

class Symeraseme < Formula
  desc "Automated GDPR/CCPA data broker removal CLI"
  homepage "https://github.com/danieljustus/symaira-eraseme"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.22.0/symeraseme_0.22.0_darwin_arm64.tar.gz"
      sha256 "8f4677c524dc47cefae12d5b7e5a7416e988e2fb11f62672201266c268d65702"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.22.0/symeraseme_0.22.0_linux_arm64.tar.gz"
      sha256 "00d9e3d3486470091f1ac5d12525c1d32e3ce770f5740e5c9f2281414e7abfe0"
    else
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.22.0/symeraseme_0.22.0_linux_amd64.tar.gz"
      sha256 "833175b1a4e335944e6899f4fe546023291f892468986513c14ce83b5be09a13"
    end
  end

  def install
    bin.install "symeraseme"
  end

  test do
    system bin/"symeraseme", "version"
  end
end
