class Lexn < Formula
  desc "Lexicon Neo — classic Lexicon/FAR TUI editor"
  homepage "https://github.com/max-ramas/lexicon-neo"
  version "0.4.2" # auto-updated by update-formula.yml — do not hand-edit
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.2/lexn_0.4.2_aarch64-apple-darwin.tar.gz"
      sha256 "a2c2ae01f79bf284335eacfb41d455d126333812c3187c753b25cec1723420cb"
    end
    on_intel do
      odie "lexn macOS Intel bottles are not in the tap yet. " \
           "Use a GitHub Release asset or: cargo install lexicon-neo --locked"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.2/lexn_0.4.2_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f12c4648eb7a4a230ff2211e0d096e6c21192e4dd71e0e0a85692dc235de8789"
    end
    on_arm do
      url "https://github.com/max-ramas/lexicon-neo/releases/download/v0.4.2/lexn_0.4.2_aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cfeb06691e712bcc2e0c0b19a0be6ff54f573b94376e42410c90437c23bf5229"
    end
  end

  def install
    bin.install "lexn"
  end

  test do
    assert_match "lexn", shell_output("#{bin}/lexn --help")
  end
end
