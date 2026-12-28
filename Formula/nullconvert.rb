class Nullconvert < Formula
  desc "Move playlists between Spotify, Deezer, YouTube Music, Tidal and more"
  homepage "https://github.com/thenullfault/nullconvert"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.9.0/nullconvert-aarch64-apple-darwin.tar.gz"
      sha256 "b23e42704cf1659019c0bff0ff79a30482beb3c5b54b71d56f06b4e7f2bc681a"
    end
    on_intel do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.9.0/nullconvert-x86_64-apple-darwin.tar.gz"
      sha256 "06473d85a73bdb90e1c5b50c6c3a5f3f62609898eedb40c6dfebff1011456b5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.9.0/nullconvert-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1f91997d1a2e8bef8bb5cb383f84f0f3fcc62b9e4213e91408fb32a7fa4c6562"
    end
    on_intel do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.9.0/nullconvert-x86_64-unknown-linux-musl.tar.gz"
      sha256 "85fcd5b47d635b496bd88d2d89162db0cc26f7fd88da8c1f01f6dc4096e192a7"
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
