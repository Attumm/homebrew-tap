cask "silo" do
  arch arm: "arm64", intel: "amd64"

  version "1.2.5"
  sha256 arm:   "fa8731fc0af36594d8a7bef82414ccc4a7299cfd27996bfa3b0e787c448231ed",
         intel: "2a0e710262af836b168b8d5240ade471a9f8fe11654c8f935de6346e724294cd"

  url "https://github.com/Attumm/silo/releases/download/v1.2.5/Silo-#{version}-macOS-#{arch}.dmg"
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
