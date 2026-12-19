# Homebrew 本地 cask：Crosslink 官方 macOS 发布包。
# 上游：https://getcrosslink.com/
cask "crosslink" do
  version "0.8.1"
  sha256 "d7d124b70e4e05477f1aa7379a3339d7a09425a88cbc22be4f088d1d0ad07351"

  url "https://getcrosslink.com/downloads/Crosslink-#{version}.dmg"
  name "Crosslink"
  desc "Share keyboard, mouse and clipboard between macOS and Linux"
  homepage "https://getcrosslink.com/"

  depends_on macos: :sonoma

  app "Crosslink.app"

  zap trash: [
    "~/Library/Application Support/Crosslink",
    "~/Library/Caches/com.crosslink.app",
    "~/Library/Caches/crosslink",
    "~/Library/HTTPStorages/com.crosslink.app",
    "~/Library/Preferences/com.crosslink.app.plist",
  ]
end
