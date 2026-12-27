class Silo < Formula
  desc "Zero-dependency Go storage and multi-protocol media server"
  homepage "https://github.com/Attumm/silo"
  version "1.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.2/silo_1.2.2_darwin_arm64.tar.gz"
      sha256 "f83b8b13d4ec2a7336e45b1c3c920f208782c0e43cef58338a628dd435d09477"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.2/silo_1.2.2_darwin_amd64.tar.gz"
      sha256 "a13e2a3de1d482d504c06ecf6386028a26fb71f5f530e41773c0bdfbe27ea3b1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.2/silo_1.2.2_linux_arm64.tar.gz"
      sha256 "5e3b3d96540aecc91b8ed7b034633e184235802603d788e656ca4c659b7c7bd2"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.2/silo_1.2.2_linux_amd64.tar.gz"
      sha256 "1222fce8e5396c791d91fe3de99068b15a65a2fcaf57ec2e6d81bc40600c4ae6"
    end
  end

  def install
    bin.install "silo"
  end

  test do
    assert_match "silo v1.2.2", shell_output("#{bin}/silo -version")
  end
end
