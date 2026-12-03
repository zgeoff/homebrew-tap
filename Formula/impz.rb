class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.15.0/impz-darwin-arm64"
      sha256 "ed2bf2696168c5833c9d942fc49bf5d2f973ed9cebbbe3243df758230dacb9ee"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.15.0/impz-darwin-x64"
      sha256 "877e0b4501d9fb539e7e447d6a0425fdc3a54e25c4e157f687482a2ce4aa5578"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.15.0/impz-linux-arm64"
      sha256 "b994e3a36118dc14806980f39b6a66af6cdf6abbaf8cb4e4e12b9a13dec23c0c"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.15.0/impz-linux-x64"
      sha256 "f3468484e0c6a44546831445c572b1f8f1a22bd97184d19d4c742183777242ce"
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
