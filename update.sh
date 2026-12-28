#!/bin/sh
# Writes the formula for the newest nullconvert release.
set -eu
repo=https://github.com/thenullfault/nullconvert
version=$(curl -fsSLI -o /dev/null -w '%{url_effective}' "$repo/releases/latest")
version=${version##*/v}
case "$version" in *[!0-9.]* | '') echo "unexpected version" >&2; exit 1 ;; esac
sums=$(curl -fsSL "$repo/releases/download/v$version/SHA256SUMS")
sum() {
  found=$(echo "$sums" | awk -v f="nullconvert-$1.tar.gz" '{ sub(/^\*/, "", $2) } $2 == f { print $1 }')
  case "$found" in *[!0-9a-f]* | '') found= ;; esac
  [ ${#found} -eq 64 ] || { echo "no single checksum for $1" >&2; exit 1; }
  echo "$found"
}
mac_arm=$(sum aarch64-apple-darwin)
mac_intel=$(sum x86_64-apple-darwin)
linux_arm=$(sum aarch64-unknown-linux-musl)
linux_intel=$(sum x86_64-unknown-linux-musl)
url="$repo/releases/download/v$version/nullconvert"
cat > Formula/nullconvert.rb <<EOF
class Nullconvert < Formula
  desc "Move playlists between Spotify, Deezer, YouTube Music, Tidal and more"
  homepage "$repo"
  license "MIT"

  on_macos do
    on_arm do
      url "$url-aarch64-apple-darwin.tar.gz"
      sha256 "$mac_arm"
    end
    on_intel do
      url "$url-x86_64-apple-darwin.tar.gz"
      sha256 "$mac_intel"
    end
  end

  on_linux do
    on_arm do
      url "$url-aarch64-unknown-linux-musl.tar.gz"
      sha256 "$linux_arm"
    end
    on_intel do
      url "$url-x86_64-unknown-linux-musl.tar.gz"
      sha256 "$linux_intel"
    end
  end

  def install
    bin.install "nullconvert"
    generate_completions_from_executable(bin/"nullconvert", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nullconvert --version")
  end
end
EOF
