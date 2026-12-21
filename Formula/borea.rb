class Borea < Formula
  desc "Unified local-first DevSecOps scanner across 27 Borea engines, 395 rules, live MCP probe, and compliance evidence"
  homepage "https://borean.dev/devsecops/"
  url "https://github.com/borean-dev/borea/archive/refs/tags/v2.4.0.tar.gz"
  sha256 "54490407a22d90c3cffca55bd856d6b5416f68dcf971408b8810b2951ab221a2"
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
    assert_match "2.2.0", shell_output("#{bin}/borea --version")
    output = shell_output("#{bin}/borea scan #{libexec}/test/fixtures/good --fail-on none")
    assert_match "0 active", output
  end
end
