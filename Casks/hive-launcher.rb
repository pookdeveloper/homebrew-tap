cask "hive-launcher" do
  version "0.3.1"
  sha256 "d5cc4c8de0b3e3d976187356ef6260f0dc17eb4aaa4c8ed6c8dffee913628496"

  url "https://github.com/pookdeveloper/hive-launcher/releases/download/v#{version}/HiveLauncher-#{version}.zip"
  name "HiveLauncher"
  desc "Spatial keyboard app switcher for the menu bar"
  homepage "https://github.com/pookdeveloper/hive-launcher"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "HiveLauncher.app"

  zap trash: "~/Library/Preferences/io.github.pookdeveloper.hivelauncher.plist"

  caveats <<~EOS
    HiveLauncher is not signed with an Apple Developer ID. On first launch allow it in
    System Settings → Privacy & Security → Open Anyway, or run:
      xattr -dr com.apple.quarantine #{appdir}/HiveLauncher.app
  EOS
end
