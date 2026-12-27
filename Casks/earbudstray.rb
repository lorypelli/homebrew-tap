cask "earbudstray" do
  version :latest
  sha256 :no_check

  url "https://github.com/lorypelli/EarBudsTray/releases/latest/download/EarBudsTray.dmg"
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
