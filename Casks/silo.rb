cask "silo" do
  arch arm: "arm64", intel: "amd64"

  version "1.2.3"
  sha256 arm:   "751e259bc65d3b7b41c17b3d581dcaa3794cc50357fbe3f4bc9b142f692011f9",
         intel: "7ca7db675f2852ad07a8705e5d09c1e82502491667b6717e98f3a03a46555222"

  url "https://github.com/Attumm/silo/releases/download/v1.2.3/Silo-#{version}-macOS-#{arch}.dmg"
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
