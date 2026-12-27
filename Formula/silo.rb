class Silo < Formula
  desc "Zero-dependency Go storage and multi-protocol media server"
  homepage "https://github.com/Attumm/silo"
  version "1.2.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.3/silo_1.2.3_darwin_arm64.tar.gz"
      sha256 "aae732bb1f765965e0b9fee07ffb0fd033bc4313a8acd8c46d2004b9bc21157b"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.3/silo_1.2.3_darwin_amd64.tar.gz"
      sha256 "2130890671b2cf500f6858b72858c7e7fc32ac9e40b4e616a3137126fe08c3cc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.3/silo_1.2.3_linux_arm64.tar.gz"
      sha256 "aa7fc7d65921d07a583888ffc5785ea5cc4f41e16ec62628cf4444349a4eea39"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.3/silo_1.2.3_linux_amd64.tar.gz"
      sha256 "44703a373af146c85539a1f7555e523124945a54c7981b6b84b36b4280df5783"
    end
  end

  def install
    bin.install "silo"
  end

  test do
    assert_match "silo v1.2.3", shell_output("#{bin}/silo -version")
  end
end
