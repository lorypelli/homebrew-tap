cask "earbudstray" do
  version "2026.12.29,46"
  sha256 "c551525a36f404d626cfb5ff2d5b3fbf4210b6afa275d3e909a3221307cd5f38"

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
