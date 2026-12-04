class Cutver < Formula
  desc "Cut a release. Bump SemVer. Every project, every language"
  homepage "https://github.com/cutver/cutver"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v0.23.0/cutver-plugins-0.23.0-macos-arm64.tar.gz"
      sha256 "3751762d9225e3ba0695699516fcca52529bc8be421afee0b84e6d93af32a0c8"
    end
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v0.23.0/cutver-plugins-0.23.0-macos-x86_64.tar.gz"
      sha256 "280fb8538d70e9bec4f986e72af3abc9310a3475bd3a4c4a4cb38bcdb4d8e537"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v0.23.0/cutver-plugins-0.23.0-linux-musl-x86_64.tar.gz"
      sha256 "a693381658c598eacec2410f2f343cd0c211d2045eb2667a1239f447b3a3d000"
    end
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v0.23.0/cutver-plugins-0.23.0-linux-musl-arm64.tar.gz"
      sha256 "fdcb7405b0589281c95a85e8717c0ae1b7ed939fb6f03ccf8cdaa15f17643a78"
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
