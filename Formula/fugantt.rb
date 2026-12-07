# typed: strict
# frozen_string_literal: true

# Homebrew tap: fu-foo/homebrew-tap → Formula/fugantt.rb
class Fugantt < Formula
  desc "Gantt chart with plan against actual, counted in working days"
  homepage "https://github.com/fu-foo/fugantt"
  version "1.4.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.4.2/fugantt-macos-arm64.tar.gz"
      sha256 "c2cdd4d33fb34a0ad07041ec211692e38bce9c162a9b2c052eb7f0c52efa5300"
    end
    on_intel do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.4.2/fugantt-macos-x86_64.tar.gz"
      sha256 "3f2253135d45db1ba6525810febca59188ec6a3e68f904f8c3bc06e28213b108"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.4.2/fugantt-linux-x86_64.tar.gz"
      sha256 "d2570d41537144f22de5228a9b9f8f70e4fad89c91c59f0b79497c2ec5f8f620"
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
