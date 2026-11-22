# Homebrew formula for the akev command-line tool (rendered by scripts/package-manifests.sh).
class Akev < Formula
  desc "Fast HTTP(S) debugging proxy: intercept, inspect, mock and replay traffic"
  homepage "https://akev.dev"
  license "AGPL-3.0-or-later"

  on_macos do
    url "https://github.com/akevdev/akev/releases/download/v0.1.2/akev-0.1.2-universal-apple-darwin.tar.gz"
    sha256 "ae707b5df147ea56452ae931203ff567447f0bb56452afae0346b9e24ca495ec"
  end

  on_linux do
    on_intel do
      url "https://github.com/akevdev/akev/releases/download/v0.1.2/akev-0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6e8b76c3ea7bc8eda31d1d06f655e0025d3d4bbbfb58c4022970ff4b4129e81"
    end
    on_arm do
      url "https://github.com/akevdev/akev/releases/download/v0.1.2/akev-0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f817ded24a68a38369221def0b6bddea7adf7d1f58664cb7a7050735fc6f0e1"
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
