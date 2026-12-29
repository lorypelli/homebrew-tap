cask "earbudstray" do
  version "2026.12.29,55"
  sha256 "e965026a8d557c435402ea29df854572def55f286f5a11fd5510b168777a84e2"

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
