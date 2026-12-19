class Ardisk < Formula
  desc "Parallel disk usage analyzer, a du replacement"
  homepage "https://artools.io"
  version "0.3.8"
  license "MIT"

  livecheck do
    url "https://github.com/Emperorex/artools"
    regex(/^ardisk-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/Emperorex/artools/releases/download/ardisk-v#{version}/ardisk-macos-arm64"
      sha256 "d22d15459d35f11b93464780008af9ff299b8292090cfa743bf1a2a16e1e5e58"
    end
    on_intel do
      url "https://github.com/Emperorex/artools/releases/download/ardisk-v#{version}/ardisk-macos-x86_64"
      sha256 "f4ac65cdbc0e5db58f9cb40d1d62ad0f300d5afe3270e70c8c18b5344738f67e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Emperorex/artools/releases/download/ardisk-v#{version}/ardisk-linux-arm64"
      sha256 "4d2a89a1f967198e2e0c32c7cc48fc512493f6d5b6495233d2c203285ad512ac"
    end
    on_intel do
      url "https://github.com/Emperorex/artools/releases/download/ardisk-v#{version}/ardisk-linux-x86_64"
      sha256 "96684593744d0378eb823a514394cf31d9c5c2ca62c6f008dd2d4cf5808d0c2b"
    end
  end

  def install
    # The release asset is the bare binary, named for its platform.
    bin.install Dir["ardisk-*"].first => "ardisk"
    # The download isn't executable until Homebrew's cleanup after install.
    chmod 0755, bin/"ardisk"
    # The binary prints its own manual page, from the same definitions as
    # --help, so it always matches the installed version.
    (man1/"ardisk.1").write Utils.safe_popen_read(bin/"ardisk", "--generate-man")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ardisk --version")
    (testpath/"data/big.bin").write "x" * 100_000
    assert_match "data", shell_output("#{bin}/ardisk #{testpath} --apparent-size")
  end
end
