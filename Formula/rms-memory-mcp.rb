class RmsMemoryMcp < Formula
  desc "Persistent local-first memory MCP server for AI coding agents"
  homepage "https://github.com/max-ramas/rms-memory-mcp"
  version "1.7.0" # auto-updated by update-formula.yml — do not hand-edit
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/max-ramas/rms-memory-mcp/releases/download/v1.7.0/rms_memory_mcp_1.7.0_aarch64-apple-darwin.tar.gz"
      sha256 "ebabf1f507a2d6b5e100f21dee1f8773803f5704bba7480169c66f43df68c498"
    end
    on_intel do
      odie "rms-memory-mcp dropped macOS Intel (x86_64) builds as of v1.0.1. " \
           "Build from source: https://github.com/max-ramas/rms-memory-mcp#option-2-build-from-source"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/max-ramas/rms-memory-mcp/releases/download/v1.7.0/rms_memory_mcp_1.7.0_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8fd65ca27e354bd7203433bf80abf98c28a79a8ca6a8baffdaed79b1df5f573f"
    end
    on_arm do
      url "https://github.com/max-ramas/rms-memory-mcp/releases/download/v1.7.0/rms_memory_mcp_1.7.0_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a43576efe9059c8b58573bf9f51fb8a012a193453042704f72d364feee5e748b"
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
