cask "hive-launcher" do
  version "0.2.0"
  sha256 "a0ee4244747852e8a6fd04fd512a7e4aeb0131360a729cc0ed5e7c374f52aab3"

  url "https://github.com/pookdeveloper/hive-launcher/releases/download/v#{version}/HiveLauncher-#{version}.zip"
  name "HiveLauncher"
  desc "Spatial keyboard app switcher for the menu bar"
  homepage "https://github.com/pookdeveloper/hive-launcher"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "HiveLauncher.app"

  zap trash: "~/Library/Preferences/io.github.pookdeveloper.hivelauncher.plist"

  caveats <<~EOS
    HiveLauncher is not signed with an Apple Developer ID. On first launch allow it in
    System Settings → Privacy & Security → Open Anyway, or run:
      xattr -dr com.apple.quarantine #{appdir}/HiveLauncher.app
  EOS
end
