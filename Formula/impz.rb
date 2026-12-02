class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.6.0/impz-darwin-arm64"
      sha256 "a2d22a939c6466744eaa7b6384fa6b2ec55f61c439b6c3c5b58793df4b650f27"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.6.0/impz-darwin-x64"
      sha256 "06a2b08499b473e7d160e0f4565c09f950ede6f94286a36378dc3ee7805d8c58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.6.0/impz-linux-arm64"
      sha256 "32de3d369d6485679918ad0433f098edb77d3fe7e86dfdda289b5820e15575bb"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.6.0/impz-linux-x64"
      sha256 "ca01d0a3611b427926d66ae811f15130bdb6ad3ff6b762709f4658e5dc46395d"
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
