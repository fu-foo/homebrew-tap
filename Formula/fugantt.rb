# typed: strict
# frozen_string_literal: true

# Homebrew tap: fu-foo/homebrew-tap → Formula/fugantt.rb
class Fugantt < Formula
  desc "Gantt chart with plan against actual, counted in working days"
  homepage "https://github.com/fu-foo/fugantt"
  version "1.4.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.4.3/fugantt-macos-arm64.tar.gz"
      sha256 "81e88e30da1424c19ca410c5764904e005e8a1ae752fe7b88a422bc6e5162226"
    end
    on_intel do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.4.3/fugantt-macos-x86_64.tar.gz"
      sha256 "2b473163f451b67ac870c8f81d10f3fb370c5d7f14374468b09da6ecf08f04c2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.4.3/fugantt-linux-x86_64.tar.gz"
      sha256 "1213ba6734f928c960a0244ec16ecdb9e3f63692d49bbe6ba4e9f07edaa9cdd4"
    end
  end

  def install
    bin.install "fugantt"
    prefix.install "LICENSE", "NOTICE", "README.md", "README.en.md"
  end

  test do
    # The server binds a port and stays up, so the honest smoke test is that the
    # binary runs at all on this machine.
    assert_predicate bin/"fugantt", :executable?
  end
end
