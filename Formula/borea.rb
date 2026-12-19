class Borea < Formula
  desc "Unified local-first security and config scanner across 13 Borea engines"
  homepage "https://borean.dev"
  url "https://github.com/borean-dev/borea/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "049ca926611502a5933b9285a1698d5fdc99314446c12aa38ec1d9ad7ffee4ea"
  license "MIT"

  def install
    libexec.install Dir["*"]
    (bin/"borea").write <<~EOS
      #!/usr/bin/env bash
      set -euo pipefail
      if command -v bun >/dev/null 2>&1; then
        exec bun "#{libexec}/src/cli.ts" "$@"
      elif command -v node >/dev/null 2>&1; then
        exec node --experimental-strip-types "#{libexec}/src/cli.ts" "$@"
      else
        echo "borea requires bun or node >= 22.6 in PATH" >&2
        exit 1
      fi
    EOS
    chmod 0755, bin/"borea"
  end

  test do
    output = shell_output("#{bin}/borea scan #{libexec}/test/fixtures/good")
    assert_match "0 findings", output
  end
end
