cask "tarovoice" do
  version "0.12.1"
  sha256 "5866f38e6567ba678bc7e4e0c8f622ab2bdc7151be689d2eb7fd3989afc0464f"

  url "https://github.com/cloveric/tarovoice/releases/download/v#{version}/QingYu-v#{version}-arm64.dmg",
      verified: "github.com/cloveric/tarovoice/"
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
