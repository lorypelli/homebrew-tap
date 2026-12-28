cask "earbudstray" do
  version "2026.12.28,36"
  sha256 "ea9ca021621c424e71ed5a6b31c3585d9b89b9179a20a3028e6846f2495e47ed"

  url "https://github.com/lorypelli/EarBudsTray/releases/download/#{version.csv.first}/EarBudsTray.dmg"
  name "EarBudsTray"
  desc "Battery and settings for J53 Bluetooth earbuds"
  homepage "https://github.com/lorypelli/EarBudsTray"

  depends_on macos: :sequoia

  app "EarBudsTray.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/EarBudsTray.app"],
        writable_paths: ["EarBudsTray.app"],
        writable_base:  :appdir
  end

  uninstall quit: "dev.lorypelli.EarBudsTray"

  zap trash: "~/Library/Preferences/dev.lorypelli.EarBudsTray.plist"
end
