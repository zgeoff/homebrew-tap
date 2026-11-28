class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "7.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.11.0/impz-darwin-arm64"
      sha256 "8bef6db5212ddbe400661d13b11b56866b672fef4831ba13529becd77895afdd"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.11.0/impz-darwin-x64"
      sha256 "0f59f01635a0615dfafce7bbde9508c44d453a722049aebfdb9b1551db8deb1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.11.0/impz-linux-arm64"
      sha256 "e88d446666f167c0bbc69e4d546374f28dac4fac23480cb093ec958c011a9d48"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.11.0/impz-linux-x64"
      sha256 "3782bdd82b9976b224750b6324b843f4331a8ba3dc62676dba21f5f4f1d38787"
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
