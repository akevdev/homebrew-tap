# Homebrew formula for the akev command-line tool (rendered by scripts/package-manifests.sh).
class Akev < Formula
  desc "Fast HTTP(S) debugging proxy: intercept, inspect, mock and replay traffic"
  homepage "https://akev.dev"
  license "AGPL-3.0-or-later"

  on_macos do
    url "https://github.com/akevdev/akev/releases/download/v0.1.3/akev-0.1.3-universal-apple-darwin.tar.gz"
    sha256 "98a60bdf791db139008cd0f726168bc2a2eeffcf518db82895961a2d08a01ef4"
  end

  on_linux do
    on_intel do
      url "https://github.com/akevdev/akev/releases/download/v0.1.3/akev-0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2b9ca45863d9bab3d2e433c00d3edde23b4f41a9839805be7b711f415834d223"
    end
    on_arm do
      url "https://github.com/akevdev/akev/releases/download/v0.1.3/akev-0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ac9183597213fd61d2927cc1315db85eb2b1601a569b78075c7d32cb875f6635"
    end
  end

  def install
    bin.install "akev"
    generate_completions_from_executable(bin/"akev", "completions")
    doc.install "README.md", "CHANGELOG.md"
    (share/"licenses/akev").install "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akev --version")
  end
end
