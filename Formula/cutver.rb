class Cutver < Formula
  desc "Cut a release. Bump SemVer. Every project, every language"
  homepage "https://github.com/cutver/cutver"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v2.1.0/cutver-plugins-2.1.0-macos-arm64.tar.gz"
      sha256 "4ba1cc7973edb93759685d5197026d25959814338a494b8741af144f352cec66"
    end
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v2.1.0/cutver-plugins-2.1.0-macos-x86_64.tar.gz"
      sha256 "bdff4442ee06c968211026b68c719c293c89931e62478ca84fed3f5ba4f4eb16"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v2.1.0/cutver-plugins-2.1.0-linux-musl-x86_64.tar.gz"
      sha256 "de2da39082bc1edbc50f8628d86168c91aaa2c72d791fbd8eb95825e27b5a75d"
    end
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v2.1.0/cutver-plugins-2.1.0-linux-musl-arm64.tar.gz"
      sha256 "c010719a096a03246cc2cb350b5f5ecd4b871cf8fa96f7d5cb24489c3fc75cb6"
    end
  end

  conflicts_with "cutver-plugins", because: "both install the cutver binary"

  def install
    bin.install "cutver"
  end

  test do
    assert_match "cutver #{version}", shell_output("#{bin}/cutver --version")
  end
end
