# Homebrew 本地 cask：Gotify Desktop 官方 macOS 发布包。
# 上游：https://github.com/RedwindA/gotify-desktop
cask "gotify-desktop" do
  version "0.3.14"
  sha256 "64f0526ea032abea27b172c424666c15e1fcb8645eddc06564319e4de986606e"

  url "https://github.com/RedwindA/gotify-desktop/releases/download/v#{version}/Gotify-Desktop-#{version}-macos-universal.dmg"
  name "Gotify Desktop"
  desc "Desktop client for Gotify push notifications"
  homepage "https://github.com/RedwindA/gotify-desktop"

  depends_on macos: :monterey

  app "Gotify Desktop.app"

  zap trash: [
    "~/Library/Application Support/Gotify Desktop",
    "~/Library/Caches/Gotify Desktop",
    "~/Library/Caches/com.austin.gotifydesktop",
    "~/Library/WebKit/com.austin.gotifydesktop",
    "~/Library/Preferences/com.austin.gotifydesktop.plist",
  ]
end
