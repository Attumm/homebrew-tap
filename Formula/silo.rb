class Silo < Formula
  desc "Zero-dependency Go storage and multi-protocol media server"
  homepage "https://github.com/Attumm/silo"
  version "1.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.0/silo_1.2.0_darwin_arm64.tar.gz"
      sha256 "99938ae72eadabe3511ab61e3606489ceb929c526e7b5d052ed3b1fa6d315b84"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.0/silo_1.2.0_darwin_amd64.tar.gz"
      sha256 "03a1fd8503858834ccb2fc0b3424c0553f97d839fa5653308782db68e57b91a1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.0/silo_1.2.0_linux_arm64.tar.gz"
      sha256 "77da155293b6b902d5889b75fe9dbbbcde55d267d77cc6e75ed79e0123c54831"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.0/silo_1.2.0_linux_amd64.tar.gz"
      sha256 "02be29b4c2024acbf5dd4628ae48130a39dc96d8551cf01d0ef1dac7c3881ef6"
    end
  end

  def install
    bin.install "silo"
  end

  test do
    assert_match "silo v1.2.0", shell_output("#{bin}/silo -version")
  end
end
