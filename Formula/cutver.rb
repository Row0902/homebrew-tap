class Cutver < Formula
  desc "Cut a release. Bump SemVer. Every project, every language"
  homepage "https://github.com/cutver/cutver"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v2.0.0/cutver-plugins-2.0.0-macos-arm64.tar.gz"
      sha256 "44c4ec8c742fd981022387ab341836afb164d003c621471b0683895a9b26e071"
    end
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v2.0.0/cutver-plugins-2.0.0-macos-x86_64.tar.gz"
      sha256 "e3287f50c237ef73a53774ea3fb0c029add95de9cd2310df4c8647bc2b4e3361"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v2.0.0/cutver-plugins-2.0.0-linux-musl-x86_64.tar.gz"
      sha256 "b05155a092741edf922777fc5dd6a3c63d05d453550ff2fc17bb5c523d5af1b9"
    end
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v2.0.0/cutver-plugins-2.0.0-linux-musl-arm64.tar.gz"
      sha256 "f45fdcc10a9759f18f51dd9a7312557952044ae3fc42f7f8ec8641c78b6a78d7"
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
