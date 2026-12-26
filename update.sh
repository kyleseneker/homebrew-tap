#!/bin/sh
# Writes the formula for a release of goedit, such as: sh update.sh v0.6.1
set -eu
release=https://github.com/kyleseneker/goedit/releases/download/${1:?which release?}
sums=$(curl -fsSL "$release/checksums.txt")

download() {
  file=goedit_$1.tar.gz
  sum=$(echo "$sums" | awk -v file="$file" '$2 == file { print $1 }')
  [ -n "$sum" ] || { echo "$file isn't in the release" >&2; exit 1; }
  printf '      url "%s"\n      sha256 "%s"\n' "$release/$file" "$sum"
}

darwin_arm64=$(download darwin_arm64)
darwin_amd64=$(download darwin_amd64)
linux_arm64=$(download linux_arm64)
linux_amd64=$(download linux_amd64)

cat > "$(dirname "$0")/Formula/goedit.rb" <<END
class Goedit < Formula
  desc "Text editor for the terminal with Vim's keys and nothing to set up"
  homepage "https://kyle.seneker.io/goedit/"
  license "MIT"

  on_macos do
    on_arm do
$darwin_arm64
    end
    on_intel do
$darwin_amd64
    end
  end

  on_linux do
    on_arm do
$linux_arm64
    end
    on_intel do
$linux_amd64
    end
  end

  def install
    bin.install "goedit"
  end

  test do
    assert_equal "goedit v#{version}", shell_output("#{bin}/goedit --version").strip
  end
end
END
