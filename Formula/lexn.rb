class Lexn < Formula
  desc "Lexicon Neo — classic Lexicon/FAR TUI editor"
  homepage "https://github.com/max-ramas/lexicon-neo"
  version "0.4.3" # auto-updated by update-formula.yml — do not hand-edit
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.3/lexn_0.4.3_aarch64-apple-darwin.tar.gz"
      sha256 "8b38452ae672bfc432d19de7c2bc38455179e8f48272c51736c2c06e141bfbab"
    end
    on_intel do
      odie "lexn macOS Intel bottles are not in the tap yet. " \
           "Use a GitHub Release asset or: cargo install lexicon-neo --locked"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.3/lexn_0.4.3_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0a36ed9750e3781edeb8e1bdf98fe67a0a532dd0d8b8aa177210a693d093ade2"
    end
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.3/lexn_0.4.3_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "485babab5c5add691ad034286e63faca769bc1b437e84fc8d7445a7d2d812f41"
    end
  end

  def install
    bin.install "lexn"
  end

  test do
    assert_match "lexn", shell_output("#{bin}/lexn --help")
  end
end
