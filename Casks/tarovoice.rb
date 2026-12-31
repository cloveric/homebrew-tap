cask "tarovoice" do
  version "0.15.0"
  sha256 "89b6dac57f0b4049d980ab5d50b54bcd867c055ba3fa1e9cb61dc945d3bd2584"

  url "https://github.com/cloveric/tarovoice/releases/download/v#{version}/QingYu-v#{version}-arm64.dmg"
  name "QingYu"
  name "清语"
  desc "Voice typing that runs on your own computer and tidies up what you say"
  homepage "https://cloveric.github.io/tarovoice/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "QingYu.app"

  uninstall quit: "com.tarobird.qingyu"

  zap trash: [
    "~/Library/Application Support/QingYuIME",
    "~/Library/Caches/com.tarobird.qingyu",
    "~/Library/HTTPStorages/com.tarobird.qingyu",
    "~/Library/Preferences/com.tarobird.qingyu.plist",
    "~/Library/Saved Application State/com.tarobird.qingyu.savedState",
  ]
end
