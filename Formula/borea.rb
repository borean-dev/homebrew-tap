class Borea < Formula
  desc "Unified local-first DevSecOps scanner across 27 Borea engines, 389 rules, agent hooks, and compliance evidence"
  homepage "https://borean.dev/devsecops/"
  url "https://github.com/borean-dev/borea/archive/refs/tags/v2.1.0.tar.gz"
  sha256 "f16dec7e1d98ff4578b2e323d6049a1ae0d0d333e2567100eb47babcf4478c53"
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
