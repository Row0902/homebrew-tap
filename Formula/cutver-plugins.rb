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
      url "https://github.com/cutver/cutver/releases/download/v0.22.0/cutver-plugins-0.22.0-macos-arm64.tar.gz"
      sha256 "b133c330540f748cb81c81128233ba70c3df5a50fb79f4eb301863565a975ba6"
    end
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v0.22.0/cutver-plugins-0.22.0-macos-x86_64.tar.gz"
      sha256 "adee4daa3f40b17862142c202bfc6203e063c754c09c2ace412b79287f17acf3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v0.22.0/cutver-plugins-0.22.0-linux-musl-x86_64.tar.gz"
      sha256 "59e385ed1699e93fe5d35ecd8e1c6c65b33ca8a7a61f1a1f527bdf8249cffa0e"
    end
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v0.22.0/cutver-plugins-0.22.0-linux-musl-arm64.tar.gz"
      sha256 "9cd5b796f27672493f1cf67dd8c6a42e10216c9f6b65b279af3d195ea4c67983"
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
