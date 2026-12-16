# typed: false
# frozen_string_literal: true

class Symeraseme < Formula
  desc "Automated GDPR/CCPA data broker removal CLI"
  homepage "https://github.com/danieljustus/symaira-eraseme"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.25.1/symeraseme_0.25.1_darwin_arm64.tar.gz"
      sha256 "d8826366369cd718ef35b39786e72a1e468af67e938e4de99ed44013754c888d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.25.1/symeraseme_0.25.1_linux_arm64.tar.gz"
      sha256 "a89286daf5aff3609cf9023e9adbe704b71144ad39cf472359228272b3a7ce1c"
    else
      url "https://github.com/danieljustus/symaira-eraseme/releases/download/v0.25.1/symeraseme_0.25.1_linux_amd64.tar.gz"
      sha256 "afa85ee26240afa30e0393eebaa99cff85252ecbc7626b464fa97f748e73a87b"
    end
  end

  def install
    bin.install "symeraseme"
  end

  test do
    system bin/"symeraseme", "version"
  end
end
