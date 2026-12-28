class Nullconvert < Formula
  desc "Move playlists between Spotify, Deezer, YouTube Music, Tidal and more"
  homepage "https://github.com/thenullfault/nullconvert"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.6.0/nullconvert-aarch64-apple-darwin.tar.gz"
      sha256 "3d2a0f2d202661178847e9189aa6253b8b20318a65dc4dcb94cbfda75deed998"
    end
    on_intel do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.6.0/nullconvert-x86_64-apple-darwin.tar.gz"
      sha256 "b935cbe932322421b5669449c1d5516e4e81afc8feff2920a4bfce81e15e3d2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.6.0/nullconvert-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bbc531f0578048146fd9fa3ed330b5985039aeb60cccc880ba2d26ee4354ef36"
    end
    on_intel do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.6.0/nullconvert-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c01855fb3ab27b18dff9b9f35f01c61ed6025ba2e689b88b08696cb8e3ea3cce"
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
