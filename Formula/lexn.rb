class Lexn < Formula
  desc "Lexicon Neo — classic Lexicon/FAR TUI editor"
  homepage "https://github.com/max-ramas/lexicon-neo"
  version "0.4.0" # auto-updated by update-formula.yml — do not hand-edit
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.0/lexn_0.4.0_aarch64-apple-darwin.tar.gz"
      sha256 "a74e76baf7e6d6f5309c84a29d0242e319ef679bf599a6f1afa61b2b9c3e8c45"
    end
    on_intel do
      odie "lexn macOS Intel bottles are not in the tap yet. " \
           "Use a GitHub Release asset or: cargo install lexicon-neo --locked"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.0/lexn_0.4.0_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cb374bf9c8b480729a686d380565251a32b3c2588eb3a43e53face3504e61789"
    end
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.0/lexn_0.4.0_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d72edb3e27d947e921236e83469c5e0048e0b43afe30bc835653eb092c2f1141"
    end
  end

  def install
    bin.install "lexn"
  end

  test do
    assert_match "lexn", shell_output("#{bin}/lexn --help")
  end
end
