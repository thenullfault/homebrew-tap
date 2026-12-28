class Nullconvert < Formula
  desc "Move playlists between Spotify, Deezer, YouTube Music, Tidal and more"
  homepage "https://github.com/thenullfault/nullconvert"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.8.0/nullconvert-aarch64-apple-darwin.tar.gz"
      sha256 "f9a3f437aca3541d05eebe3cc8dce4920d79a25067dce68fef4ed7d3ff602c78"
    end
    on_intel do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.8.0/nullconvert-x86_64-apple-darwin.tar.gz"
      sha256 "d2c69422028d65f7a569c3fd343ca363f546669f37e7133c95f466daac9d3a50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.8.0/nullconvert-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e623759fcedf54e732a54d6adac0de2aa91e752f42189767101c5bcbf2b77fb6"
    end
    on_intel do
      url "https://github.com/thenullfault/nullconvert/releases/download/v0.8.0/nullconvert-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c87f7c810efe92031770d1c334dd2fd990e671ca5fc0624814cbbc8fafa9d42c"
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
