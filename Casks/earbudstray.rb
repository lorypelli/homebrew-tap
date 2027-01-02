cask "earbudstray" do
  version "2027.1.2,96"
  sha256 "31c223a8b49bfd4b89101af6ba894894342c4a9e24892c566b5baa650ba46e7e"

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
