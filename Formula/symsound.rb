# typed: false
# frozen_string_literal: true

# Written by scripts/homebrew-tap.sh in danieljustus/symaira-soundworks. DO NOT EDIT.
class Symsound < Formula
  desc "Local text-to-speech, voice library and audio production"
  homepage "https://github.com/danieljustus/symaira-soundworks"
  url "https://github.com/danieljustus/symaira-soundworks/releases/download/v0.6.0/symsound-0.6.0-macos-arm64.tar.gz"
  sha256 "8be8d423d1ad1f517ae85f397eb2d5b7d84c2c2515bfd38a1c1b89c15eff936d"
  license "Apache-2.0"

  # The command line and its model worker. The app comes with the cask, which links this same
  # `symsound`, so install either one: Homebrew cannot declare a conflict between a formula and
  # a cask, and a second install fails at the link step. Apple Silicon only.
  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "bin/symsound"
    # symsound looks for its worker in ../libexec/symsound next to itself.
    (libexec/"symsound").install Dir["libexec/symsound/*"]
  end

  def caveats
    <<~EOS
      This formula installs the command line only. The app is the cask, which
      links the same `symsound` command, so install either one:
        brew install --cask danieljustus/tap/symsoundworks
      The models are downloaded on first use; `symsound doctor` says what is
      in place. FFmpeg is needed for chapter marks, MP3 and M4B.
    EOS
  end

  test do
    assert_match "symsound #{version}", shell_output("#{bin}/symsound version")
    assert_path_exists libexec/"symsound/symsound-engine"
  end
end
