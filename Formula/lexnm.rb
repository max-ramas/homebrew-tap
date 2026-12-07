class Lexnm < Formula
  desc "Lexicon Neo Mini — small static TUI editor for Linux"
  homepage "https://github.com/max-ramas/lexicon-neo"
  version "0.4.2" # auto-updated by update-formula.yml — do not hand-edit
  license "AGPL-3.0-only"

  # Linux only. The top-level URL is the x86_64 build: Homebrew needs a URL on
  # every system to load the formula, and `depends_on :linux` refuses the rest.
  url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.2/lexnm_0.4.2_x86_64-unknown-linux-musl.tar.gz"
  sha256 "09439403a87ebd415ea279f7dee6772f180b22242f26bb6723bc8c1c94fb6153"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.2/lexnm_0.4.2_aarch64-unknown-linux-musl.tar.gz"
      sha256 "6547db1752451fc37aaaa0ce52f994aaf0ae40d40b3e50b11f14663c7f06935d"
    end
  end

  def install
    bin.install "lexnm"
  end

  test do
    assert_match "lexnm", shell_output("#{bin}/lexnm --help")
  end
end
