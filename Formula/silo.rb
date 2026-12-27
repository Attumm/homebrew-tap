class Silo < Formula
  desc "Zero-dependency Go storage and multi-protocol media server"
  homepage "https://github.com/Attumm/silo"
  version "1.2.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.4/silo_1.2.4_darwin_arm64.tar.gz"
      sha256 "ba7c8da5b8a26a22b0d8f1630f78380c4740a7ec6d22f0e1eb994450545ec274"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.4/silo_1.2.4_darwin_amd64.tar.gz"
      sha256 "a582d920b30914643552e0cc365101a254a97edd2340063e315172a2640c6b84"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.4/silo_1.2.4_linux_arm64.tar.gz"
      sha256 "880ece2319286e04084bf9fe9ba6c89bfb0714bc645844414e102eb1d8cdcbfd"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.4/silo_1.2.4_linux_amd64.tar.gz"
      sha256 "0ed1c20690b36b8c952f1fd7741b09b595cad11814684b5e877f5875bc3d9860"
    end
  end

  def install
    bin.install "silo"
  end

  test do
    assert_match "silo v1.2.4", shell_output("#{bin}/silo -version")
  end
end
