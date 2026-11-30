class Lexn < Formula
  desc "Lexicon Neo — classic Lexicon/FAR TUI editor"
  homepage "https://github.com/max-ramas/lexicon-neo"
  version "0.1.1" # auto-updated by update-formula.yml — do not hand-edit
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.1.1/lexn_0.1.1_aarch64-apple-darwin.tar.gz"
      sha256 "8e86e3986a0fb92b97298166817903b78b7e829e2064b29318bb4d96b113ae44"
    end
    on_intel do
      odie "lexn macOS Intel bottles are not in the tap yet. " \
           "Use a GitHub Release asset or: cargo install lexicon-neo --locked"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.1.1/lexn_0.1.1_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "677843b2f635af7b380a37e5f74b4697df2267d6467742a1852a5e68312e5674"
    end
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.1.1/lexn_0.1.1_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f02836dfaf98ac23323b86d45f5b134879ba5940eb72ffff61197cb4d8c34299"
    end
  end

  def install
    bin.install "lexn"
  end

  test do
    assert_match "lexn", shell_output("#{bin}/lexn --help")
  end
end
