class Goedit < Formula
  desc "Text editor for the terminal with Vim's keys and nothing to set up"
  homepage "https://kyle.seneker.io/goedit/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kyleseneker/goedit/releases/download/v0.6.1/goedit_darwin_arm64.tar.gz"
      sha256 "fdda33fa506eb6ce0870d0185a1b01cee42ac3f8a823740a48685e1eee68b5f1"
    end
    on_intel do
      url "https://github.com/kyleseneker/goedit/releases/download/v0.6.1/goedit_darwin_amd64.tar.gz"
      sha256 "c7837109c5305008308d0f4b4774c1c70fcbd2ded895b48ace019f4a784c8f5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kyleseneker/goedit/releases/download/v0.6.1/goedit_linux_arm64.tar.gz"
      sha256 "6cec53639792f1a1e53bd7f0424a64c4786beba2c302fa0d3a6cf46499ceffd2"
    end
    on_intel do
      url "https://github.com/kyleseneker/goedit/releases/download/v0.6.1/goedit_linux_amd64.tar.gz"
      sha256 "f4acd14234cb962a2f16eae064c399b4a0475578240eaf5cb465fe188a277c4c"
    end
  end

  def install
    bin.install "goedit"
  end

  test do
    assert_equal "goedit v#{version}", shell_output("#{bin}/goedit --version").strip
  end
end
