class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.3.0/impz-darwin-arm64"
      sha256 "6f2374ddb1efde59e214cf88bfabbbbebe7167d2145ac22eacfdd5c5c2d36865"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.3.0/impz-darwin-x64"
      sha256 "74425e8c0b68b004dbd5240154cb9aa59a799cc3b2a1809ef2083e7ef94a2c48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.3.0/impz-linux-arm64"
      sha256 "a2d8c9ba7d01a32ef7632cf9c01d4ef434d2c46589ff4112c88a24cdd07b972d"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.3.0/impz-linux-x64"
      sha256 "edc93b4d4388695a317f00cb264b4895d1faf91604e193ecc3eeda53d69a0fc1"
    end
  end

  def install
    # a bare download may arrive without +x, and the completions below run
    # the binary before Homebrew fixes modes
    binary = Dir["impz-*"].first
    chmod 0755, binary
    bin.install binary => "impz"
    generate_completions_from_executable(bin/"impz", "completion")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/impz --version").strip
  end
end
