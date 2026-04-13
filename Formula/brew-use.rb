class BrewUse < Formula
  desc "Homebrew mirror source manager - quickly switch between mirrors"
  homepage "https://github.com/yurongcode/brew-use"
  url "https://github.com/yurongcode/brew-use/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "1a489ee27827d5d9c2375009e1258032576be95e9b1c4ecc0ca3b45d2bcf56ac"
  license "MIT"
  head "https://github.com/yurongcode/brew-use.git", branch: "main"

  def install
    bin.install "bin/brew-use"
  end

  def caveats
    <<~EOS
      Add the following line to your shell profile (~/.zshrc or ~/.bashrc):
        eval ""
    EOS
  end

  test do
    assert_match "brew-use", shell_output("\#{bin}/brew-use --version")
  end
end
