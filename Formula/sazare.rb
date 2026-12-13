# typed: false
# frozen_string_literal: true

# Homebrew formula for fhir-sazare — a single-binary FHIR R4 server.
#
# Installing via Homebrew also sidesteps the macOS Gatekeeper "unidentified
# developer" dialog: brew downloads aren't quarantined the way a browser
# download is, so `sazare-server` runs without the "move to trash" prompt.
class Sazare < Formula
  desc "Single-binary FHIR R4 server — the easiest way to run FHIR locally"
  homepage "https://github.com/fu-foo/fhir-sazare"
  version "0.32.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fu-foo/fhir-sazare/releases/download/v0.32.10/sazare-server-macos-arm64.tar.gz"
      sha256 "11c40cb524014d8e90fba0455716908e1c32f0615dde990ea63ef8efe367fa07"
    end
    on_intel do
      url "https://github.com/fu-foo/fhir-sazare/releases/download/v0.32.10/sazare-server-macos-amd64.tar.gz"
      sha256 "cf902c2bbeeb8e08fe7bc2c105f20dc6f6d4d2383de6efb9970efc492bbe06b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fu-foo/fhir-sazare/releases/download/v0.32.10/sazare-server-linux-arm64.tar.gz"
      sha256 "2098c56ddb90b4bbfcc370498a0de1d89d9c8132a78647fef6bcb181cbdce453"
    end
    on_intel do
      url "https://github.com/fu-foo/fhir-sazare/releases/download/v0.32.10/sazare-server-linux-amd64.tar.gz"
      sha256 "93e49aeacbbd6cc74b7982dd67b0ffe852f1103a3dbf8ae35f2c034e2a43ac26"
    end
  end

  def install
    bin.install "sazare-server"
  end

  # `brew services start sazare`: runs the server in the foreground under
  # launchd / systemd. Without a configuration file it uses the user's data
  # directory; ~/.config/sazare/config.yaml (or the platform equivalent) is
  # picked up when present.
  #
  # The server writes var/log/sazare.log itself and turns it over at 50 MB
  # (sazare.log.1 keeps the one before; SAZARE_LOG_FILE, from 0.17 — older
  # versions log to stdout, which goes to the same file).
  service do
    run [opt_bin/"sazare-server", "run"]
    keep_alive true
    working_dir var/"sazare"
    environment_variables SAZARE_LOG_FILE: (var/"log/sazare.log").to_s
    log_path var/"log/sazare.log"
    error_log_path var/"log/sazare.log"
  end

  def post_install
    (var/"sazare").mkpath
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sazare-server version")
    port = free_port
    pid = fork do
      ENV["SAZARE_PORT"] = port.to_s
      ENV["SAZARE_DATA_DIR"] = testpath/"data"
      exec bin/"sazare-server", "run"
    end
    sleep 5
    assert_match(/"status":"ok"/, shell_output("curl -fsS http://127.0.0.1:#{port}/health"))
  ensure
    Process.kill("TERM", pid) if pid
  end
end
