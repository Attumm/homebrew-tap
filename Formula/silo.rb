class Silo < Formula
  desc "Zero-dependency Go storage and multi-protocol media server"
  homepage "https://github.com/Attumm/silo"
  version "1.2.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.5/silo_1.2.5_darwin_arm64.tar.gz"
      sha256 "bf1192209baf9b91b4b9bdaab5cff61227054fbbe96c4e8093ce2df78ea6a733"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.5/silo_1.2.5_darwin_amd64.tar.gz"
      sha256 "650f3e424c563f30eb588478f6ec1357c0dd96d482b398bca31a7b2378a0a3db"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.5/silo_1.2.5_linux_arm64.tar.gz"
      sha256 "0cc0f98c92602a68c5ba3745cd9b6b110b909868424b1b8a9be21c401a158d90"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.5/silo_1.2.5_linux_amd64.tar.gz"
      sha256 "67c8d18f60d695aaeae38639353d5c6a8308ceea3dca5916aa4085e5c58e251d"
    end
  end

  def install
    bin.install "silo"
  end

  test do
    assert_match "silo v1.2.5", shell_output("#{bin}/silo -version")
  end
end
