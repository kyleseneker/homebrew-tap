class Goedit < Formula
  desc "Text editor for the terminal with Vim's keys and nothing to set up"
  homepage "https://kyle.seneker.io/goedit/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kyleseneker/goedit/releases/download/v0.7.0/goedit_darwin_arm64.tar.gz"
      sha256 "44516317739108256310ee2d1008b63fa614b1376a5c9f012f66fb78cd52bd09"
    end
    on_intel do
      url "https://github.com/kyleseneker/goedit/releases/download/v0.7.0/goedit_darwin_amd64.tar.gz"
      sha256 "fcf3251cdece3e416fca5dc95b0cdcc0b4ad1e11eb3ca91102e58b1428412daa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kyleseneker/goedit/releases/download/v0.7.0/goedit_linux_arm64.tar.gz"
      sha256 "67876e4530c2e96d4dc9d3d4822c0308042eb79d9caad9e8a9a53cbad95f97ae"
    end
    on_intel do
      url "https://github.com/kyleseneker/goedit/releases/download/v0.7.0/goedit_linux_amd64.tar.gz"
      sha256 "71fc217a1c9b36b1c7bef0b053895181337894283559f3bde990459f9c687757"
    end
  end

  def install
    bin.install "goedit"
  end

  test do
    assert_equal "goedit v#{version}", shell_output("#{bin}/goedit --version").strip
  end
end
