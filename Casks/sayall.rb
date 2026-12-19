# Homebrew 本地 cask：SayAll 官方 macOS 发布包。
# 上游：https://github.com/HD838A/remote-mic-app
cask "sayall" do
  version "2.0.22"
  sha256 "74f8793e3761f2264da82a2e60eb9050c2968d257be885c75bf4ee59984613e9"

  url "https://github.com/HD838A/remote-mic-app/releases/download/v#{version}/SayAll-#{version}-561.zip"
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
