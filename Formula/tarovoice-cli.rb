class TarovoiceCli < Formula
  desc "Voice typing with local speech recognition"
  homepage "https://github.com/cloveric/tarovoice"
  version "0.15.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/cloveric/tarovoice/releases/download/v0.15.0/QingYu-CLI-v0.15.0-macos-arm64.zip"
      sha256 "509824913767f96b489d91d5d5169166208b90358fdb31e72b380afb63c06405"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cloveric/tarovoice/releases/download/v0.15.0/QingYu-CLI-v0.15.0-linux-x64.tar.gz"
      sha256 "f324f92eccd5eeed2e97fba2e6f00e5d4e59f9adb1ffc11bfec460f9e7340065"
    end
    on_arm do
      url "https://github.com/cloveric/tarovoice/releases/download/v0.15.0/QingYu-CLI-v0.15.0-linux-arm64.tar.gz"
      sha256 "cd633dd8d9f15fbb46f87261c1f56b474ea13ebfabcca1e87cd451c9a578c2b9"
    end
  end

  def install
    bin.install "qingyu-cli"
    if OS.linux?
      pkgshare.install "sensevoice-worker.cjs", "tinyasr-worker.cjs", "xasr-worker.cjs"
      doc.install "LINUX.md"
    end
  end

  test do
    assert_match "GitHub", shell_output("#{bin}/qingyu-cli --data-dir #{testpath} format 'Git Hub'")
  end
end
