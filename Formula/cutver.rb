class Cutver < Formula
  desc "Cut a release. Bump SemVer. Every project, every language"
  homepage "https://github.com/cutver/cutver"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v2.2.0/cutver-plugins-2.2.0-macos-arm64.tar.gz"
      sha256 "da012bc62dc2807c1f36c5e9ea620385c06e3c3f1361dfd84f61de591932b0a5"
    end
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v2.2.0/cutver-plugins-2.2.0-macos-x86_64.tar.gz"
      sha256 "61568ea633a6a228fb8d8a123704f899350019ddc076729b9691efe9e260f3c4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v2.2.0/cutver-plugins-2.2.0-linux-musl-x86_64.tar.gz"
      sha256 "2f8d38b9305d8c4b663871e049d3f4d593af7e696d651ea222d2f60725926dc7"
    end
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v2.2.0/cutver-plugins-2.2.0-linux-musl-arm64.tar.gz"
      sha256 "326650ae991dc6f49df24e40f63c47eb726012d05e1a897889ae1ed998801b7b"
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
