cask "silo" do
  arch arm: "arm64", intel: "amd64"

  version "1.2.0"
  sha256 arm:   "ecca844e7a0d6fe62740d193d74e0cd963d7ffffc43f35222ce3a5b23d08194b",
         intel: "c42b4804da7e564bb125b0f45d164eca0900a567b4b4c87bb106a3082c1b01bc"

  url "https://github.com/Attumm/silo/releases/download/v1.2.0/Silo-#{version}-macOS-#{arch}.dmg"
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
