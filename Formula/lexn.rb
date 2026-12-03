class Lexn < Formula
  desc "Lexicon Neo — classic Lexicon/FAR TUI editor"
  homepage "https://github.com/max-ramas/lexicon-neo"
  version "0.4.1" # auto-updated by update-formula.yml — do not hand-edit
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.1/lexn_0.4.1_aarch64-apple-darwin.tar.gz"
      sha256 "69a71be5abf357d850292863b2900a526fbcf3b5a4843a3a9259df52daf8f71d"
    end
    on_intel do
      odie "lexn macOS Intel bottles are not in the tap yet. " \
           "Use a GitHub Release asset or: cargo install lexicon-neo --locked"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.1/lexn_0.4.1_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b19e8960523b4ee611c2f818c4c58936c79b15af6bbb104683d953e1c8feef7a"
    end
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.1/lexn_0.4.1_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1f0bf28a6f9f306d7441482f575823b53a6041295c1f9f1cc55cfeb2d00c527"
    end
  end

  def install
    bin.install "lexn"
  end

  test do
    assert_match "lexn", shell_output("#{bin}/lexn --help")
  end
end
