class Lexn < Formula
  desc "Lexicon Neo — classic Lexicon/FAR TUI editor"
  homepage "https://github.com/max-ramas/lexicon-neo"
  version "0.1.0" # auto-updated by update-formula.yml — do not hand-edit
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.1.0/lexn_0.1.0_aarch64-apple-darwin.tar.gz"
      sha256 "ae9c9fd42427b436cf4b66901cbff9915309e18c62ff28b17032ae1ab1a8406c"
    end
    on_intel do
      odie "lexn macOS Intel bottles are not in the tap yet. " \
           "Use a GitHub Release asset or: cargo install lexicon-neo --locked"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.1.0/lexn_0.1.0_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06e421a517baec23f50be4d0bd950f90ef3ac1dfc204b2fb4a76cbc9813fefc8"
    end
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.1.0/lexn_0.1.0_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "849c31a05d6db3ed5b884aae67e67a2020c82eacdb46f1a82d8ad539b8293874"
    end
  end

  def install
    bin.install "lexn"
  end

  test do
    assert_match "lexn", shell_output("#{bin}/lexn --help")
  end
end
