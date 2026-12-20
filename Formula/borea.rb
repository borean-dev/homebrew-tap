class Borea < Formula
  desc "Unified local-first DevSecOps scanner across 27 Borea engines, 389 rules, agent hooks, and compliance evidence"
  homepage "https://borean.dev/devsecops/"
  url "https://github.com/borean-dev/borea/archive/refs/tags/v2.1.0.tar.gz"
  sha256 "f491e24169d9f6823f73f7a0f211cdcb100b0def08a9a4aed554015a8ccef325"
  license "MIT"

  def install
    libexec.install Dir["*"]
    (bin/"borea").write <<~EOS
      #!/usr/bin/env bash
      set -euo pipefail
      if command -v node >/dev/null 2>&1; then
        exec node "#{libexec}/dist/cli.js" "$@"
      elif command -v bun >/dev/null 2>&1; then
        exec bun "#{libexec}/dist/cli.js" "$@"
      else
        echo "borea requires node or bun in PATH" >&2
        exit 1
      fi
    EOS
    chmod 0755, bin/"borea"
  end

  test do
    assert_match "2.1.0", shell_output("#{bin}/borea --version")
    output = shell_output("#{bin}/borea scan #{libexec}/test/fixtures/good --fail-on none")
    assert_match "0 active", output
  end
end
