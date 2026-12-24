class RmsMemoryMcp < Formula
  desc "Persistent local-first memory MCP server for AI coding agents"
  homepage "https://github.com/max-ramas/rms-memory-mcp"
  version "1.7.1" # auto-updated by update-formula.yml — do not hand-edit
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/max-ramas/rms-memory-mcp/releases/download/v1.7.1/rms_memory_mcp_1.7.1_aarch64-apple-darwin.tar.gz"
      sha256 "2eba9f22cd202cb1eaeefe7a350595a515cb58230129c51750fa1876e446daf5"
    end
    on_intel do
      odie "rms-memory-mcp dropped macOS Intel (x86_64) builds as of v1.0.1. " \
           "Build from source: https://github.com/max-ramas/rms-memory-mcp#option-2-build-from-source"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/max-ramas/rms-memory-mcp/releases/download/v1.7.1/rms_memory_mcp_1.7.1_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9674f0548e99b509620599a51bc41d6af5ba6cbfcbc58031fd09918139384358"
    end
    on_arm do
      url "https://github.com/max-ramas/rms-memory-mcp/releases/download/v1.7.1/rms_memory_mcp_1.7.1_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c0e1c4b34fa93facb97d5226128ff25823f56fe1e2ea6d94e7dd77e6c419c15"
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
