# typed: false
# frozen_string_literal: true

class Symeraseme < Formula
  desc "Automated GDPR/CCPA data broker removal CLI"
  homepage "https://github.com/danieljustus/symaira-eraseme"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.26.0/symeraseme_0.26.0_darwin_arm64.tar.gz"
      sha256 "f77b8a9a8170747f5132739e125c84c33c4afedc12fe9647c910399d10fef5cd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.26.0/symeraseme_0.26.0_linux_arm64.tar.gz"
      sha256 "8f29464d64131e9a5692dc7fb5e320bb8a70c813675ba4204bc6b59d3bd8d64f"
    else
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.26.0/symeraseme_0.26.0_linux_amd64.tar.gz"
      sha256 "ee7eca71fc3edff4e32344ffacf3dda50d155f328e3f377cd04c4496c5b5948f"
    end
  end

  def install
    bin.install "symeraseme"
  end

  test do
    system bin/"symeraseme", "version"
  end
end
