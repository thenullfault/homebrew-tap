class Nullconvert < Formula
  desc "Move playlists between Spotify, Deezer, YouTube Music, Tidal and more"
  homepage "https://github.com/thenullfault/nullconvert"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.7.0/nullconvert-aarch64-apple-darwin.tar.gz"
      sha256 "a91e6d9c1bcc04d2f4a0ebadca6c00cc88094cf8c7fb96ddb4ccbbeae7c4d26b"
    end
    on_intel do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.7.0/nullconvert-x86_64-apple-darwin.tar.gz"
      sha256 "362b7492cd745f5533091009dec53b08b14122944563b9daabc94575d553fc14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.7.0/nullconvert-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dce5fadf3121bc8c6a2a336774d4eb9c8edd1059da4e8032da23b2f17ce63851"
    end
    on_intel do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.7.0/nullconvert-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6e3225c208abb7a387d7cc76820df48717e051df215c3a16f48e3c2b61dc23cb"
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
