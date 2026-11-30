class CutverPlugins < Formula
  desc "Cut a release. Bump SemVer. Every project, every language (plugin-enabled build)"
  homepage "https://github.com/cutver/cutver"
  license "MIT"

  # S8/D8: this formula is a shim for exactly one release.  now installs this same
  # plugin-enabled build, so all that is left here is the name a script may still say. The
  # removal is a future change on purpose: a formula that vanished in the release that
  # deprecated it would break  for everyone who had not read the changelog.
  deprecate! date: "2026-12-01", because: "cutver installs the same plugin-enabled build; this shim is removed in the next release"

  on_macos do
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v0.22.1/cutver-plugins-0.22.1-macos-arm64.tar.gz"
      sha256 "248ded3414e5b97613a9d7dbd1517764d550988acff546cd9468e65795686f99"
    end
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v0.22.1/cutver-plugins-0.22.1-macos-x86_64.tar.gz"
      sha256 "9cb4eea0b289b67e088fced97c7bc076152845a0825e553672dbb9bc4d46a67a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v0.22.1/cutver-plugins-0.22.1-linux-musl-x86_64.tar.gz"
      sha256 "5d5ff4ec90b98d0ce41a3df09179e8716757301b11dbe45a7f4c1ab5bac3a9bc"
    end
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v0.22.1/cutver-plugins-0.22.1-linux-musl-arm64.tar.gz"
      sha256 "aa664325fd343e6acf4e216379de4326ee9331456dbe1b8f7ff72a2650731281"
    end
  end

  conflicts_with "cutver", because: "both install the cutver binary"

  def install
    bin.install "cutver"
  end

  test do
    assert_match "cutver #{version}", shell_output("#{bin}/cutver --version")
    assert_match "plugin", shell_output("#{bin}/cutver plugin --help")
  end
end
