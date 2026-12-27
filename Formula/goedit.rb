class Goedit < Formula
  desc "Text editor for the terminal with Vim's keys and nothing to set up"
  homepage "https://kyle.seneker.io/goedit/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kyleseneker/goedit/releases/download/v0.6.2/goedit_darwin_arm64.tar.gz"
      sha256 "badcbf9993a66607aff18eab521fb70210920b1a20b532b495a153c10b641199"
    end
    on_intel do
      url "https://github.com/kyleseneker/goedit/releases/download/v0.6.2/goedit_darwin_amd64.tar.gz"
      sha256 "ced077b8d79349e6949f107b68f3153b06bd90cec60e634d328204c8aa6a1f60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kyleseneker/goedit/releases/download/v0.6.2/goedit_linux_arm64.tar.gz"
      sha256 "0646e590390089047a076ff3388f0159b56c50455b96f82376ef2ba3c9572dbc"
    end
    on_intel do
      url "https://github.com/kyleseneker/goedit/releases/download/v0.6.2/goedit_linux_amd64.tar.gz"
      sha256 "9d336eb84bc7532884631e350494d54e0ee637b93f61db5c55fce72bfb52ed52"
    end
  end

  def install
    bin.install "goedit"
  end

  test do
    assert_equal "goedit v#{version}", shell_output("#{bin}/goedit --version").strip
  end
end
