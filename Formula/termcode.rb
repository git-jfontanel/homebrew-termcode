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

  # Nerd Font symbols for prompt icons. termcode sends this font to the browser
  # itself, so it doesn't need to be installed as a system font.
  resource "symbols-font" do
    url "https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/NerdFontsSymbolsOnly.tar.xz"
    sha256 "01172f37db8543edb102e5cb5c64101c9f4686630804d49b419aa07b23a69996"
  end

  def install
    bin.install "bin/termcode"
    resource("symbols-font").stage do
      pkgshare.install "SymbolsNerdFontMono-Regular.ttf", "LICENSE" => "LICENSE-nerd-fonts"
    end
  end

  test do
    assert_match "Usage: termcode", shell_output("#{bin}/termcode --help")
    assert_match version.to_s, shell_output("#{bin}/termcode --version")
    assert_path_exists pkgshare/"SymbolsNerdFontMono-Regular.ttf"
  end
end
