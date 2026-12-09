class Lexnm < Formula
  desc "Lexicon Neo Mini — small static TUI editor for Linux"
  homepage "https://github.com/max-ramas/lexicon-neo"
  version "0.4.3" # auto-updated by update-formula.yml — do not hand-edit
  license "AGPL-3.0-only"

  # Linux only. The top-level URL is the x86_64 build: Homebrew needs a URL on
  # every system to load the formula, and `depends_on :linux` refuses the rest.
  url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.3/lexnm_0.4.3_x86_64-unknown-linux-musl.tar.gz"
  sha256 "5bc757698d509ca38db151bd79b66e01b4e91b50c7fa724236381aea7ea28285"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.3/lexnm_0.4.3_aarch64-unknown-linux-musl.tar.gz"
      sha256 "9fb5743eb2bb5804e1045cf7953927e5fd703d6f23b0ff59fc3e86a11f68da6f"
    end
  end

  def install
    bin.install "lexnm"
  end

  test do
    assert_match "lexnm", shell_output("#{bin}/lexnm --help")
  end
end
