class Borea < Formula
  desc "Unified local-first DevSecOps scanner across 27 Borea engines, 395 rules, live MCP probe, and compliance evidence"
  homepage "https://borean.dev/devsecops/"
  url "https://github.com/borean-dev/borea/archive/refs/tags/v3.0.0.tar.gz"
  sha256 "9d0cb36e20e17ad1a42c804379def901212b9f1c8deff48c0a40d4339cfda975"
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
