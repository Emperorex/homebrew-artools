class Argrep < Formula
  desc "Parallel recursive text search, a grep replacement"
  homepage "https://artools.io"
  version "0.4.1"
  license "MIT"

  livecheck do
    url "https://github.com/Emperorex/artools"
    regex(/^argrep-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/Emperorex/artools/releases/download/argrep-v#{version}/argrep-macos-arm64"
      sha256 "fe3694a512a878dc091b00e52fbe91ed9d294660132f774b2fd20ccbf8014d13"
    end
    on_intel do
      url "https://github.com/Emperorex/artools/releases/download/argrep-v#{version}/argrep-macos-x86_64"
      sha256 "2d039fb4e405c20c5faa0a946f803e8ea253010a16343d9424d0ec8054f3186b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Emperorex/artools/releases/download/argrep-v#{version}/argrep-linux-arm64"
      sha256 "721b167b11c4b5b462680d8f033431d00019d31f1af6c4864c6b5212fd54246f"
    end
    on_intel do
      url "https://github.com/Emperorex/artools/releases/download/argrep-v#{version}/argrep-linux-x86_64"
      sha256 "08636fb80f0e0f54a6501f9ddec8abab2714dbf6b6c392b199c45acfc7f7593f"
    end
  end

  def install
    # The release asset is the bare binary, named for its platform.
    bin.install Dir["argrep-*"].first => "argrep"
    # The download isn't executable until Homebrew's cleanup after install.
    chmod 0755, bin/"argrep"
    # The binary prints its own manual page, from the same definitions as
    # --help, so it always matches the installed version.
    (man1/"argrep.1").write Utils.safe_popen_read(bin/"argrep", "--generate-man")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/argrep --version")
    (testpath/"a.txt").write "needle here\nhay\n"
    assert_equal "a.txt:needle here\n", shell_output("#{bin}/argrep needle a.txt")
    # Nothing matched: exit status 1, as with grep.
    shell_output("#{bin}/argrep absent a.txt", 1)
  end
end
