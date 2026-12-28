# typed: false
# frozen_string_literal: true

class Symeraseme < Formula
  desc "Automated GDPR/CCPA data broker removal CLI"
  homepage "https://github.com/danieljustus/symaira-eraseme"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.28.0/symeraseme_0.28.0_darwin_arm64.tar.gz"
      sha256 "5039ceb84842a67ebefb060e17b31b8033d136e2817278a37baecdbb0d03b577"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.28.0/symeraseme_0.28.0_linux_arm64.tar.gz"
      sha256 "f129a97e80194b39e2e311edb511fb2c435b70a7963c8725ed3da3e5d067cb45"
    else
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.28.0/symeraseme_0.28.0_linux_amd64.tar.gz"
      sha256 "c05802aab1b069d5d9a7a2f8a856a916959a13a84274f710095e38af48fb8ac1"
    end
  end

  def install
    bin.install "symeraseme"
  end

  test do
    system bin/"symeraseme", "version"
  end
end
