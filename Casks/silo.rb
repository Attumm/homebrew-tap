cask "silo" do
  arch arm: "arm64", intel: "amd64"

  version "1.2.6"
  sha256 arm:   "618d370d6f4cff4f7dcd30ec2dfdd33575f104b354fdf916b0a937f36de3f1b6",
         intel: "ae2c4b8654a39e974da7e1dfcd1e6c66fffbd5d7bcfd40390e8c09815022194a"

  url "https://github.com/Attumm/silo/releases/download/v1.2.6/Silo-#{version}-macOS-#{arch}.dmg"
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
