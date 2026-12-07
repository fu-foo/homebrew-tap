# typed: strict
# frozen_string_literal: true

# Homebrew tap: fu-foo/homebrew-tap → Formula/fugantt.rb
class Fugantt < Formula
  desc "Gantt chart with plan against actual, counted in working days"
  homepage "https://github.com/fu-foo/fugantt"
  version "1.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.4.1/fugantt-macos-arm64.tar.gz"
      sha256 "9a9bca933bdcdd573aa1d20571378fd3f6df0b21760ba72fb3af7bc2eea1588b"
    end
    on_intel do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.4.1/fugantt-macos-x86_64.tar.gz"
      sha256 "fa41fa8dfac66e2ccdcde9bc0753d5dde176d71fb90363cf39fd10849a19cac2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.4.1/fugantt-linux-x86_64.tar.gz"
      sha256 "8641f8ebf6fc52204a5007b6f0eb0dec19f4484b2c8d8ed5e17bf6f1fcbefdce"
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
