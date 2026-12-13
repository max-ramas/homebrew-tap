class RmsMemoryMcp < Formula
  desc "Persistent local-first memory MCP server for AI coding agents"
  homepage "https://github.com/max-ramas/rms-memory-mcp"
  version "1.6.0" # auto-updated by update-formula.yml — do not hand-edit
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/max-ramas/rms-memory-mcp/releases/download/v1.6.0/rms_memory_mcp_1.6.0_aarch64-apple-darwin.tar.gz"
      sha256 "4314bb3ced4fd55daa28d1361be7bd4f77e0ecde09b12b1eb2d31f5dbe4ee525"
    end
    on_intel do
      odie "rms-memory-mcp dropped macOS Intel (x86_64) builds as of v1.0.1. " \
           "Build from source: https://github.com/max-ramas/rms-memory-mcp#option-2-build-from-source"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/max-ramas/rms-memory-mcp/releases/download/v1.6.0/rms_memory_mcp_1.6.0_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b89ea292af71a7c1f4b94dbe2679f5e533cac6fc3f64936258f652ecc0e972dd"
    end
    on_arm do
      url "https://github.com/max-ramas/rms-memory-mcp/releases/download/v1.6.0/rms_memory_mcp_1.6.0_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "82e3c3f5d653832c37b7350221c7b77c9ea7784261945d7032b1bd33caba4d41"
    end
  end

  def install
    # Confirmed: the compiled binary inside every rms-memory-*.tar.gz is
    # named "rms-memory" (not "rms-memory-mcp") — matches the CLI usage
    # documented in the project README (`rms-memory serve`, etc).
    bin.install "rms-memory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rms-memory --version")
  end
end
