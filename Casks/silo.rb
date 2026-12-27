cask "silo" do
  arch arm: "arm64", intel: "amd64"

  version "1.2.2"
  sha256 arm:   "7085bff0ee3b61cffef8ee564b823f313176759dbf79bdc896fe75711dd7377a",
         intel: "a8b6e05a03650088d3adde75f8377a798c83596ef05b1b72ef942721d64af6cb"

  url "https://github.com/Attumm/silo/releases/download/v1.2.2/Silo-#{version}-macOS-#{arch}.dmg"
  name "Silo"
  desc "Native desktop file and media server for Smart TV, phone, music, e-readers, and WebDAV"
  homepage "https://attumm.github.io/silo/"

  depends_on macos: :big_sur

  app "Silo.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Silo.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/silo",
    "~/Library/Preferences/io.github.attumm.silo.desktop.plist",
  ]
end
