cask "silo" do
  arch arm: "arm64", intel: "amd64"

  version "1.2.1"
  sha256 arm:   "f70a96a533f59922dad092f6b2c6ff43d35b82515e015721e88733b9ed052b6a",
         intel: "b06367fcfc0d98d25bdc5be761141e94bec5b53767fd7f4f6eeefc327f6ba5b9"

  url "https://github.com/Attumm/silo/releases/download/v1.2.1/Silo-#{version}-macOS-#{arch}.dmg"
  name "Silo"
  desc "Native desktop file and media server for Smart TV, phone, music, e-readers, and WebDAV"
  homepage "https://attumm.github.io/silo/"

  depends_on macos: ">= :big_sur"

  app "Silo.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Silo.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/silo",
    "~/Library/Preferences/io.github.attumm.silo.desktop.plist",
  ]
end
