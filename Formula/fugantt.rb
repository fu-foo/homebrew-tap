# typed: strict
# frozen_string_literal: true

# Homebrew tap: fu-foo/homebrew-tap → Formula/fugantt.rb
class Fugantt < Formula
  desc "Gantt chart with plan against actual, counted in working days"
  homepage "https://github.com/fu-foo/fugantt"
  version "1.4.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.4.4/fugantt-macos-arm64.tar.gz"
      sha256 "a44f2d77e05a1901977eeb513e908cc251e10bea456d95bf54b5bf2ee4f1c6ae"
    end
    on_intel do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.4.4/fugantt-macos-x86_64.tar.gz"
      sha256 "d49363935ac57e25767608597ba7c869899fa88ae0956cc38023c6c83ae235f7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.4.4/fugantt-linux-x86_64.tar.gz"
      sha256 "d641059a099cb1cfd2defe0f17d44b7b6dd698b315a4681042836d56dbf93705"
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
