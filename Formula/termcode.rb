class Termcode < Formula
  desc "Your terminal and VS Code in the browser"
  homepage "https://github.com/git-jfontanel/homebrew-termcode"
  url "https://github.com/git-jfontanel/homebrew-termcode/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "ce4dd82e08d46281df964c5ddd02752376b18db8189edb361511acad2fbf6a86"
  license "MIT"
  head "https://github.com/git-jfontanel/homebrew-termcode.git", branch: "main"

  depends_on "code-server"
  depends_on :macos
  depends_on "ttyd"

  def install
    bin.install "bin/termcode"
  end

  def caveats
    <<~EOS
      To show prompt icons (oh-my-posh, starship, powerlevel10k) in the
      browser terminal, install the Nerd Font symbols:
        brew install --cask font-symbols-only-nerd-font
    EOS
  end

  test do
    assert_match "Usage: termcode", shell_output("#{bin}/termcode --help")
    assert_match version.to_s, shell_output("#{bin}/termcode --version")
  end
end
