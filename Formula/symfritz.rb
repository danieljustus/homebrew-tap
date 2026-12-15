# typed: strict
# frozen_string_literal: true

# Generated from the Rust release archive. Do not edit manually.
class Symfritz < Formula
  desc "CLI to administer, analyse, and control an AVM FRITZ!Box"
  homepage "https://github.com/danieljustus/symaira-fritz"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-fritz/releases/download/v0.12.1/symaira-fritz_0.12.1_darwin_arm64.tar.gz"
      sha256 "cf7e7068bce32ed04139b3b78566d3808af0ef3834604da056b4f6fec0f0464f"

      define_method(:install) do
        bin.install "symfritz"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/danieljustus/symaira-fritz/releases/download/v0.12.1/symaira-fritz_0.12.1_linux_amd64.tar.gz"
      sha256 "5a624dceb81559aa3edd4e65d50158136bcb9fe78cf40e1326ec292b6e643ae4"

      define_method(:install) do
        bin.install "symfritz"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/danieljustus/symaira-fritz/releases/download/v0.12.1/symaira-fritz_0.12.1_linux_arm64.tar.gz"
      sha256 "c7b843779ca82c17c7a183b6cb7cb46bec1f5579f624d1fa5bdee1802b3a9017"

      define_method(:install) do
        bin.install "symfritz"
      end
    end
  end

  test do
    system "#{bin}/symfritz", "version"
  end
end
