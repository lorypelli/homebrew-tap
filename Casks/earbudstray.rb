cask "earbudstray" do
  version "2026.12.30,74"
  sha256 "a5372168affaa54d427aadc5b3ee2988736f5e4ea4e0995df61bc65c69ae3b1a"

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
