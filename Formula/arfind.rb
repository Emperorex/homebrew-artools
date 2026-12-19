class Arfind < Formula
  desc "Parallel find replacement with globs, size and age filters"
  homepage "https://artools.io"
  version "0.3.4"
  license "MIT"

  livecheck do
    url "https://github.com/Emperorex/artools"
    regex(/^arfind-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/Emperorex/artools/releases/download/arfind-v#{version}/arfind-macos-arm64"
      sha256 "2b74af998226283ce2a961159d788f356ae76cc5b528995aaf0261e081deec6c"
    end
    on_intel do
      url "https://github.com/Emperorex/artools/releases/download/arfind-v#{version}/arfind-macos-x86_64"
      sha256 "59b79992a6ba1a99ae472112948dc56bae9615ceb7b708d6d29312503a2851ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Emperorex/artools/releases/download/arfind-v#{version}/arfind-linux-arm64"
      sha256 "c36d8682ddea6fcb3306e3945e554ffc6b1e3f477c07923d394e7c46900aaa23"
    end
    on_intel do
      url "https://github.com/Emperorex/artools/releases/download/arfind-v#{version}/arfind-linux-x86_64"
      sha256 "1fe99b051868855fad944f1b9475c1e007f91420346cc22cea6017a494485b9c"
    end
  end

  def install
    # The release asset is the bare binary, named for its platform.
    bin.install Dir["arfind-*"].first => "arfind"
    # The download isn't executable until Homebrew's cleanup after install.
    chmod 0755, bin/"arfind"
    # The binary prints its own manual page, from the same definitions as
    # --help, so it always matches the installed version.
    (man1/"arfind.1").write Utils.safe_popen_read(bin/"arfind", "--generate-man")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arfind --version")
    (testpath/"src/main.rs").write "fn main() {}\n"
    (testpath/"notes.txt").write "hello\n"
    assert_equal "src/main.rs\n", shell_output("#{bin}/arfind src --name '*.rs'")
  end
end
