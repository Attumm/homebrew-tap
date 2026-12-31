class Silo < Formula
  desc "Zero-dependency Go storage and multi-protocol media server"
  homepage "https://github.com/Attumm/silo"
  version "1.2.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.7/silo_1.2.7_darwin_arm64.tar.gz"
      sha256 "1f320bc7c1730751e6493a0e5bb362b628f39aeeb04ec50153c22054b029564d"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.7/silo_1.2.7_darwin_amd64.tar.gz"
      sha256 "c7af22f91e740ea7866dfdbffd2577d893881e61d745690ab1f61f83cc06b817"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.7/silo_1.2.7_linux_arm64.tar.gz"
      sha256 "a75239441947c50f7a53e1816da70fa3fbb22427734c9cc3e95236034e79bd5b"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.7/silo_1.2.7_linux_amd64.tar.gz"
      sha256 "8cc3af6f9bc5aa705831cf9ead0861bcd96df5a8236411d9597b7560112deff4"
    end
  end

  def install
    bin.install "silo"
  end

  test do
    assert_match "silo v1.2.7", shell_output("#{bin}/silo -version")
  end
end
