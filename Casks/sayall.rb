# Homebrew 本地 cask：SayAll 官方 macOS 发布包。
# 上游：https://github.com/HD838A/remote-mic-app
cask "sayall" do
  version "1.9.21"
  sha256 "7db1dbe7a6ab2cac7945d378263858afb74ee8c54997035fb48cf793e976b310"

  url "https://github.com/HD838A/remote-mic-app/releases/download/v#{version}/Remote-Mic-#{version}.zip"
  name "SayAll"
  desc "Turn a Bluetooth remote into a Mac wireless microphone"
  homepage "https://sayall.app/"

  depends_on macos: :sonoma

  app "SayAll.app"

  zap trash: [
    "~/Library/Application Support/RemoteMic",
    "~/Library/Caches/com.hd838a.RemoteMic",
    "~/Library/HTTPStorages/com.hd838a.RemoteMic",
    "~/Library/HTTPStorages/com.hd838a.RemoteMic.binarycookies",
    "~/Library/Preferences/com.hd838a.RemoteMic.plist",
  ]
end
