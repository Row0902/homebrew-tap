class Cutver < Formula
  desc "Cut a release. Bump SemVer. Every project, every language"
  homepage "https://github.com/cutver/cutver"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v2.3.0/cutver-plugins-2.3.0-macos-arm64.tar.gz"
      sha256 "25d9004cbbecefdc55e312363fd824d154985542d5334fac4656b9485569840e"
    end
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v2.3.0/cutver-plugins-2.3.0-macos-x86_64.tar.gz"
      sha256 "5db676f15fb392bc202ba573e2054e8f55a2fe3d39a0020b329898ad1b1e1ff1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v2.3.0/cutver-plugins-2.3.0-linux-musl-x86_64.tar.gz"
      sha256 "121ee07013c0cc9588408720e38c4bdd4d3d9c589b495725135be749e8a7edce"
    end
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v2.3.0/cutver-plugins-2.3.0-linux-musl-arm64.tar.gz"
      sha256 "ebcfd7591e1eec05ba560f14a0b62a3e1b70bc0f7bbac8be4734afe9aed1d5f9"
    end
  end

  conflicts_with "cutver-plugins", because: "both install the cutver binary"

  def install
    bin.install "cutver"
    bin.install "cutver-mcp"
  end

  test do
    assert_match "cutver #{version}", shell_output("#{bin}/cutver --version")
  end
end
