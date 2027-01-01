cask "earbudstray" do
  version "2027.1.1,83"
  sha256 "be83980954625dba398baeea122cbe24afc2c575c4d50c4b6695d628de239c46"

  url "https://github.com/lorypelli/EarBudsTray/releases/download/#{version.csv.first}/EarBudsTray.dmg"
  name "EarBudsTray"
  desc "Battery and settings for J53 Bluetooth earbuds"
  homepage "https://github.com/lorypelli/EarBudsTray"

  depends_on macos: :sequoia

  app "EarBudsTray.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/EarBudsTray.app"]
  end

  uninstall quit: "dev.lorypelli.EarBudsTray"

  zap trash: "~/Library/Preferences/dev.lorypelli.EarBudsTray.plist"
end
