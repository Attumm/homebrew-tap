class Silo < Formula
  desc "Zero-dependency Go storage and multi-protocol media server"
  homepage "https://github.com/Attumm/silo"
  version "1.2.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.6/silo_1.2.6_darwin_arm64.tar.gz"
      sha256 "e1a2630b3cd159d97c8ebfc5f0649fe73e44c66cdddf70961eb0e89a5ab6e0ea"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.6/silo_1.2.6_darwin_amd64.tar.gz"
      sha256 "c40a0d1974a6efa2a5f0483a2984f5b3ca61bef5bd48bd16f2a45f66f34a3847"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Attumm/silo/releases/download/v1.2.6/silo_1.2.6_linux_arm64.tar.gz"
      sha256 "25c4e694a4749dd5736984b2507d9e6f4660832da5a07136e3f075d79533e8df"
    else
      url "https://github.com/Attumm/silo/releases/download/v1.2.6/silo_1.2.6_linux_amd64.tar.gz"
      sha256 "0870e000855d2e9b1a35cece6ead5d17a945bad7275a04dfdd3105cb78e353c2"
    end
  end

  def install
    bin.install "silo"
  end

  test do
    assert_match "silo v1.2.6", shell_output("#{bin}/silo -version")
  end
end
