# typed: strict
# frozen_string_literal: true

# Generated from the Rust release archive. Do not edit manually.
class Symfritz < Formula
  desc "CLI to administer, analyse, and control an AVM FRITZ!Box"
  homepage "https://github.com/danieljustus/symaira-fritz"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-fritz/releases/download/v0.13.0/symaira-fritz_0.13.0_darwin_arm64.tar.gz"
      sha256 "c10b4c737438363bab5b34d815fa30871b17d456725bad81010fab0f81880caa"

      define_method(:install) do
        bin.install "symfritz"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/danieljustus/symaira-fritz/releases/download/v0.13.0/symaira-fritz_0.13.0_linux_amd64.tar.gz"
      sha256 "eeaf56ae4c95ab92892b5092265fa5285cc9c537f4db6fb6d1870a8ffc2cc05a"

      define_method(:install) do
        bin.install "symfritz"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/danieljustus/symaira-fritz/releases/download/v0.13.0/symaira-fritz_0.13.0_linux_arm64.tar.gz"
      sha256 "f336c5ce62c575d906fd9f9939b51b5cee52c755dc5a94984108a262a10862fb"

      define_method(:install) do
        bin.install "symfritz"
      end
    end
  end

  test do
    system "#{bin}/symfritz", "version"
  end
end
