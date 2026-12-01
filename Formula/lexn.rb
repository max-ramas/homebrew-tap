class Lexn < Formula
  desc "Lexicon Neo — classic Lexicon/FAR TUI editor"
  homepage "https://github.com/max-ramas/lexicon-neo"
  version "0.3.0" # auto-updated by update-formula.yml — do not hand-edit
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.3.0/lexn_0.3.0_aarch64-apple-darwin.tar.gz"
      sha256 "29ccaae9915858e62553f736a1153dc973c83b51b636519906b6eda2d200879e"
    end
    on_intel do
      odie "lexn macOS Intel bottles are not in the tap yet. " \
           "Use a GitHub Release asset or: cargo install lexicon-neo --locked"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.3.0/lexn_0.3.0_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a7476bbcf542d0151181b71a5c95ae2ed83038faee7beef9aa32ada00be7e782"
    end
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.3.0/lexn_0.3.0_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f3c7f6a5e373e487d0ea04341a68c9c53baca9c373711dc3b6aa30f7a51446a3"
    end
  end

  def install
    bin.install "lexn"
  end

  test do
    assert_match "lexn", shell_output("#{bin}/lexn --help")
  end
end
