# typed: false
# frozen_string_literal: true

class Symeraseme < Formula
  desc "Automated GDPR/CCPA data broker removal CLI"
  homepage "https://github.com/danieljustus/symaira-eraseme"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.21.0/symeraseme_0.21.0_darwin_arm64.tar.gz"
      sha256 "a2e8381f5b10f812c3239c821346cf339a136e438a1a73840061f1adec94bdb6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.21.0/symeraseme_0.21.0_linux_arm64.tar.gz"
      sha256 "f6397caa787836ccc5aae181e309aff8eb1c57252f2f817d794a391c60c5da12"
    else
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.21.0/symeraseme_0.21.0_linux_amd64.tar.gz"
      sha256 "6d84770c7a192d9fa263a6b464f4a52c18a66b3264a05086ab624967a1d39d38"
    end
  end

  def install
    bin.install "symeraseme"
  end

  test do
    system bin/"symeraseme", "version"
  end
end
