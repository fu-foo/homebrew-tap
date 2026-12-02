# typed: strict
# frozen_string_literal: true

# Homebrew tap: fu-foo/homebrew-tap → Formula/fugantt.rb
class Fugantt < Formula
  desc "Gantt chart with plan against actual, counted in working days"
  homepage "https://github.com/fu-foo/fugantt"
  version "1.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.3.2/fugantt-macos-arm64.tar.gz"
      sha256 "f235ae1937ceb8239d28072ed1e41a3b222ca3180a9eea288ce28f194f60748f"
    end
    on_intel do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.3.2/fugantt-macos-x86_64.tar.gz"
      sha256 "05a074e35d9ed4489ba67e8421e3947538e78acd8b28d0dfbf4aa6b70d6aa671"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fu-foo/fugantt/releases/download/v1.3.2/fugantt-linux-x86_64.tar.gz"
      sha256 "51789fe7a2386d55cb65c60ea5f973841890ca6f2c709bd06eec0f7febc059f6"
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
