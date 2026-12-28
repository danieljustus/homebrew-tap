# typed: strict
# frozen_string_literal: true

# Generated from the Rust release archive. Do not edit manually.
class Symfritz < Formula
  desc "CLI to administer, analyse, and control an AVM FRITZ!Box"
  homepage "https://github.com/danieljustus/symaira-fritz"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-fritz/releases/download/v0.14.0/symaira-fritz_0.14.0_darwin_arm64.tar.gz"
      sha256 "0ddb4e08163133929496f4152a2dbdc4ba077358134f1002327fc1ca5ddd8a0e"

      define_method(:install) do
        bin.install "symfritz"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/danieljustus/symaira-fritz/releases/download/v0.14.0/symaira-fritz_0.14.0_linux_amd64.tar.gz"
      sha256 "ac38dce3ba8bed69e1d83c9baaf17ac297571c00aad33042a0c1b86febef33a0"

      define_method(:install) do
        bin.install "symfritz"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/danieljustus/symaira-fritz/releases/download/v0.14.0/symaira-fritz_0.14.0_linux_arm64.tar.gz"
      sha256 "f8b6f858bf8aa13f34687648446142ca304e4bfd48718d8bbead725637b356e5"

      define_method(:install) do
        bin.install "symfritz"
      end
    end
  end

  test do
    system "#{bin}/symfritz", "version"
  end
end
