class RmsMemoryMcp < Formula
  desc "Persistent local-first memory MCP server for AI coding agents"
  homepage "https://github.com/max-ramas/rms-memory-mcp"
  version "1.6.1" # auto-updated by update-formula.yml — do not hand-edit
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/max-ramas/rms-memory-mcp/releases/download/v1.6.1/rms_memory_mcp_1.6.1_aarch64-apple-darwin.tar.gz"
      sha256 "9b3cf212a31f076d1dc2a37dff9b1ee0eee6b047c2b5f4700585757b0ce636fa"
    end
    on_intel do
      odie "rms-memory-mcp dropped macOS Intel (x86_64) builds as of v1.0.1. " \
           "Build from source: https://github.com/max-ramas/rms-memory-mcp#option-2-build-from-source"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/max-ramas/rms-memory-mcp/releases/download/v1.6.1/rms_memory_mcp_1.6.1_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d80be7d2bdc0e39b3018a62f8dd434ec556303c2186e6268783c39b4465db51"
    end
    on_arm do
      url "https://github.com/max-ramas/rms-memory-mcp/releases/download/v1.6.1/rms_memory_mcp_1.6.1_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a2f043e599bb059d1f3280c4442cde893840f9692d6e930f7169644a4dcbdf2d"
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
