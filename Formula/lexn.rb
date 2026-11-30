class Lexn < Formula
  desc "Lexicon Neo — classic Lexicon/FAR TUI editor"
  homepage "https://github.com/max-ramas/lexicon-neo"
  version "0.2.0" # auto-updated by update-formula.yml — do not hand-edit
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.2.0/lexn_0.2.0_aarch64-apple-darwin.tar.gz"
      sha256 "a4a86ead5e787bb48173c955cc9b6dfda6d94d98f85c9d4a1e53ef769f0be134"
    end
    on_intel do
      odie "lexn macOS Intel bottles are not in the tap yet. " \
           "Use a GitHub Release asset or: cargo install lexicon-neo --locked"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.2.0/lexn_0.2.0_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d4c2bc0aa898bba6c109281b8bca448bf33839a7d831797ebd578efbdb799f89"
    end
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.2.0/lexn_0.2.0_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ad71da520dfaf69894b23b7037288201320d76ddfc6fbddacc32be05b89c8d0e"
    end
  end

  def install
    bin.install "lexn"
  end

  test do
    assert_match "lexn", shell_output("#{bin}/lexn --help")
  end
end
