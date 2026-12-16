# typed: false
# frozen_string_literal: true

class Symeraseme < Formula
  desc "Automated GDPR/CCPA data broker removal CLI"
  homepage "https://github.com/danieljustus/symaira-eraseme"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.25.2/symeraseme_0.25.2_darwin_arm64.tar.gz"
      sha256 "4f568ac7677b2f83a123557f383a4bc82ef6e275814f0ef56b706de8a3c49137"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.25.2/symeraseme_0.25.2_linux_arm64.tar.gz"
      sha256 "129357eed3f262d593b6d62caebcbdb580f9c5e1f32d068f480ceb87690dd764"
    else
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.25.2/symeraseme_0.25.2_linux_amd64.tar.gz"
      sha256 "af4217ae46e35f9c4e3a5e70d701927cabb9281b1e3f0ba9f86f00b2501aef58"
    end
  end

  def install
    bin.install "symeraseme"
  end

  test do
    system bin/"symeraseme", "version"
  end
end
