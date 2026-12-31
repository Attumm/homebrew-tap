cask "silo" do
  arch arm: "arm64", intel: "amd64"

  version "1.2.7"
  sha256 arm:   "833237a2149bfa5a9ce506ae833a096ca3ac0f066ea279b521cbb7de39e65cf8",
         intel: "8ec0c6f0ad0562301e7f5a824aa2e21c0e47d0e79b4a4fd0346a2ecdd4f177f8"

  url "https://github.com/Attumm/silo/releases/download/v1.2.7/Silo-#{version}-macOS-#{arch}.dmg"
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
