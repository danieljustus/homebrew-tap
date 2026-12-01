# typed: strict
# frozen_string_literal: true

# Generated from the Rust release archive. Do not edit manually.
class Symfritz < Formula
  desc "CLI to administer, analyse, and control an AVM FRITZ!Box"
  homepage "https://github.com/danieljustus/symaira-fritz"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/danieljustus/symaira-fritz/releases/download/v0.12.0/symaira-fritz_0.12.0_darwin_arm64.tar.gz"
      sha256 "1fe6214f6f5d4bee48a7295c0a2f96baed37d471fe80919ebcdbd80b089558c8"

      define_method(:install) do
        bin.install "symfritz"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/danieljustus/symaira-fritz/releases/download/v0.12.0/symaira-fritz_0.12.0_linux_amd64.tar.gz"
      sha256 "500505d3619fd5bc1ad48d51dde3c8e5ea3f7eea9ccc888c90f6830fc57d5eba"

      define_method(:install) do
        bin.install "symfritz"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/danieljustus/symaira-fritz/releases/download/v0.12.0/symaira-fritz_0.12.0_linux_arm64.tar.gz"
      sha256 "585071c908d2e5299c7761020b644aaf2af71ff7175acbfd604bfaeef283ecc9"

      define_method(:install) do
        bin.install "symfritz"
      end
    end
  end

  test do
    system "#{bin}/symfritz", "version"
  end
end
