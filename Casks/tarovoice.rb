cask "tarovoice" do
  version "0.14.0"
  sha256 "bae95c5c00bdca8c7554ba2af905f014e9d5c0a573cddb180a37c61468bf596c"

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
