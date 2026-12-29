class TarovoiceCli < Formula
  desc "Voice typing with local speech recognition"
  homepage "https://github.com/cloveric/tarovoice"
  version "0.14.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/cloveric/tarovoice/releases/download/v0.14.0/QingYu-CLI-v0.14.0-macos-arm64.zip"
      sha256 "22a15bd568f3c72a3a01247db6d49ea38da44496d3d9fead2a87ef6e3aff2d23"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cloveric/tarovoice/releases/download/v0.14.0/QingYu-CLI-v0.14.0-linux-x64.tar.gz"
      sha256 "baf9a742d5f4760ea2f54fa667ff17ad0da4b0e4c28c38700c59e0308bbb9f39"
    end
    on_arm do
      url "https://github.com/cloveric/tarovoice/releases/download/v0.14.0/QingYu-CLI-v0.14.0-linux-arm64.tar.gz"
      sha256 "c967fe64c76ad4cc77e15af24bcba6f726e7f0a84346d8bfbad834c9e3b1c38c"
    end
  end

  def install
    bin.install "qingyu-cli"
    if OS.linux?
      pkgshare.install "sensevoice-worker.cjs", "xasr-worker.cjs"
      doc.install "LINUX.md"
    end
  end

  test do
    assert_match "GitHub", shell_output("#{bin}/qingyu-cli --data-dir #{testpath} format 'Git Hub'")
  end
end
