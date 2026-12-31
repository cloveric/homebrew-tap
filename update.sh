#!/usr/bin/env bash
# Points the cask and the formula at a published release: ./update.sh 0.12.1
# The checksums come from the files themselves, so run it once the release is public.
set -euo pipefail
cd "$(dirname "$0")"
version=${1:?Usage: $0 VERSION}
base=${BASE_URL:-https://github.com/cloveric/tarovoice/releases/download/v$version}

sum() {
  local file
  file=$(mktemp)
  curl --fail --silent --show-error --location --output "$file" "$base/$1"
  openssl dgst -sha256 -r "$file" | cut -d' ' -f1
  rm -f "$file"
}

if [ -z "${FORMULA_ONLY:-}" ]; then
  dmg=$(sum "QingYu-v$version-arm64.dmg")
  VERSION=$version SUM=$dmg perl -pi -e 's/^  version ".*"/  version "$ENV{VERSION}"/; s/^  sha256 ".*"/  sha256 "$ENV{SUM}"/' Casks/tarovoice.rb
fi

mac=$(sum "QingYu-CLI-v$version-macos-arm64.zip")
x64=$(sum "QingYu-CLI-v$version-linux-x64.tar.gz")
arm64=$(sum "QingYu-CLI-v$version-linux-arm64.tar.gz")
mkdir -p Formula
cat > Formula/tarovoice-cli.rb <<EOF
class TarovoiceCli < Formula
  desc "Voice typing with local speech recognition"
  homepage "https://github.com/cloveric/tarovoice"
  version "$version"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "$base/QingYu-CLI-v$version-macos-arm64.zip"
      sha256 "$mac"
    end
  end

  on_linux do
    on_intel do
      url "$base/QingYu-CLI-v$version-linux-x64.tar.gz"
      sha256 "$x64"
    end
    on_arm do
      url "$base/QingYu-CLI-v$version-linux-arm64.tar.gz"
      sha256 "$arm64"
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
EOF
