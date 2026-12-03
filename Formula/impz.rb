class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.16.0/impz-darwin-arm64"
      sha256 "d6605ce3bd453374fc6c655c8caebc22fd87bf856053362762d02d230854d2b1"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.16.0/impz-darwin-x64"
      sha256 "6adff4e6ac8620cca9a52dcc15f9850d942fe0683216a025ca63abf0b4997b73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.16.0/impz-linux-arm64"
      sha256 "785e30d678c91d5e71c8e869a2e9ebbfc5da441e188b2e2cbe2d1a89a74f3fa3"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.16.0/impz-linux-x64"
      sha256 "908c0ceaeb4a342aa2da49b79996c51219794da8128e15865528147cc4519c22"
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
