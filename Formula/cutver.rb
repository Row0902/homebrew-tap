class Cutver < Formula
  desc "Cut a release. Bump SemVer. Every project, every language"
  homepage "https://github.com/cutver/cutver"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v1.0.0/cutver-plugins-1.0.0-macos-arm64.tar.gz"
      sha256 "0baa90981f8953e7a41f4ddbac305b4cd568b0f37982884804202d394758067b"
    end
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v1.0.0/cutver-plugins-1.0.0-macos-x86_64.tar.gz"
      sha256 "abe730b40ac2304a811dcb742a89e37af9598a69e37b2af556bfd921e8933bcb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v1.0.0/cutver-plugins-1.0.0-linux-musl-x86_64.tar.gz"
      sha256 "c05111efe26759296f78ebad4bd117f2e35f466c0656999dc237a4c2a8c5c77a"
    end
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v1.0.0/cutver-plugins-1.0.0-linux-musl-arm64.tar.gz"
      sha256 "65775b71ad28e0ce58037a39cf9ce8e5fcb705b1c7ad177b39ff76791acdae6a"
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
