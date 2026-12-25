class Silo < Formula
  desc "Zero-dependency Go storage and multi-protocol media server"
  homepage "https://github.com/Attumm/silo"
  version "1.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.1/silo_1.2.1_darwin_arm64.tar.gz"
      sha256 "41b2999b0e0a9615840bad28372ecb8219ecbb4262d72755f516a6d5acf2037b"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.1/silo_1.2.1_darwin_amd64.tar.gz"
      sha256 "87f8ca21d3700734e854986a9e2acfd5349ece82d226a48bbe7f65dcbe924a57"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.1/silo_1.2.1_linux_arm64.tar.gz"
      sha256 "2301bf1920d7e597ea1191cfc250b53715b2b2d8ee9ad13761ac8f48ebfc4a44"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.1/silo_1.2.1_linux_amd64.tar.gz"
      sha256 "645186c74fa40e617e5bdf9329e5f1e274482e30ffe5507435ef4129a7007529"
    end
  end

  def install
    bin.install "silo"
  end

  test do
    assert_match "silo v1.2.1", shell_output("#{bin}/silo -version")
  end
end
