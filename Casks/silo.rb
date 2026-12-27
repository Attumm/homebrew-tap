cask "silo" do
  arch arm: "arm64", intel: "amd64"

  version "1.2.4"
  sha256 arm:   "dedabb6b6e6c79ed6a0bbdee822cf4b6b9524e412cfc6475a70dc86c7e8dafdd",
         intel: "178b6078eac98c4fa08a4dd314ea62b1bafe1ae0c9cc4d91fdf8abd665362eb6"

  url "https://github.com/Attumm/silo/releases/download/v1.2.4/Silo-#{version}-macOS-#{arch}.dmg"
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
