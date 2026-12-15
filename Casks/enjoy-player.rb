# Homebrew 本地 cask：Enjoy Player 官方 macOS 发布包。
# 上游：https://github.com/baizhiheizi/enjoy_player
cask "enjoy-player" do
  version "0.12.0"
  sha256 "156042b48b69cbc8b5a133bf962b6745b5eadbef1345d0c9df813f66441ac42f"

  url "https://github.com/baizhiheizi/enjoy_player/releases/download/v#{version}/EnjoyPlayer-macOS-v#{version}.zip"
  name "Enjoy Player"
  desc "Practice languages with your own media and transcribe spoken lines"
  homepage "https://player.enjoy.bot/"

  depends_on macos: :monterey

  app "Enjoy Player.app"
  # 上游发布包内置 Sparkle 自更新；如需用此 cask 管理版本，升级时固定新版本与 SHA-256。
end
