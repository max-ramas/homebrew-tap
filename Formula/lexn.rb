class Lexn < Formula
  desc "Lexicon Neo — classic Lexicon/FAR TUI editor"
  homepage "https://github.com/max-ramas/lexicon-neo"
  version "0.4.1" # auto-updated by update-formula.yml — do not hand-edit
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.1/lexn_0.4.1_aarch64-apple-darwin.tar.gz"
      sha256 "fca3f29b056d9b84a6b8516f7b30f9ffa9de8f76d0a1251591f77e5a51ecbd64"
    end
    on_intel do
      odie "lexn macOS Intel bottles are not in the tap yet. " \
           "Use a GitHub Release asset or: cargo install lexicon-neo --locked"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.1/lexn_0.4.1_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "80c3ea428fed0d40e3eeab13a56e52f03216c952c15c2a85c544f7f95c4252de"
    end
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.1/lexn_0.4.1_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "191dce7fc417c89a72557ba8dcede9601f3fc25139235489e8d36eb64118acc1"
    end
  end

  def install
    bin.install "lexn"
  end

  test do
    assert_match "lexn", shell_output("#{bin}/lexn --help")
  end
end
