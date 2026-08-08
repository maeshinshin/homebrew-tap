class Bx < Formula
  desc "Base64 encoder/decoder with Kubernetes Secret YAML support"
  homepage "https://github.com/maeshinshin/bx"
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/maeshinshin/bx/releases/download/v1.0.0/bx-darwin-arm64"
      sha256 "a9b0bde1e6eace3d07ca0257367b87a959bc3d37057f2c06c8521d5437f0dd8a"
    end
    on_intel do
      url "https://github.com/maeshinshin/bx/releases/download/v1.0.0/bx-darwin-amd64"
      sha256 "c5d3f1fe3b3189018e50548358729d406a9e3ad4f0f9c084c20b0050e486197c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maeshinshin/bx/releases/download/v1.0.0/bx-linux-arm64"
      sha256 "225d37bfe9186661ebdf436874a6ba0711cdd8a185ed5cd6bf443d65f9d95f76"
    end
    on_intel do
      url "https://github.com/maeshinshin/bx/releases/download/v1.0.0/bx-linux-amd64"
      sha256 "9c29c2cfae0257d21589dbc22c5b8a0b37fa9e0beb5de659ce79ff8f428268ab"
    end
  end

  license "Apache-2.0"

  def install
    bin.install Dir["bx-*"][0] => "bx"
  end

  test do
    assert_match "Base64", shell_output("#{bin}/bx --help")
  end
end
