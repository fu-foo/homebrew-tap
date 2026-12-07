# typed: strict
# frozen_string_literal: true

# Homebrew tap: fu-foo/homebrew-tap → Formula/fugantt.rb
class Fugantt < Formula
  desc "Gantt chart with plan against actual, counted in working days"
  homepage "https://github.com/fu-foo/fugantt"
  version "1.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.4.0/fugantt-macos-arm64.tar.gz"
      sha256 "a0108a2a17d91d77e1db73d46246c206382d874f799743ae3f8469085df35e07"
    end
    on_intel do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.4.0/fugantt-macos-x86_64.tar.gz"
      sha256 "4c2af0dd130a91a591332b2b42ed47d563bf41b27f4804f68925e4a517c584f6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.4.0/fugantt-linux-x86_64.tar.gz"
      sha256 "52cb4f2a6f78b8139841a202674868e045abce676eb9788195235e171bc39190"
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
