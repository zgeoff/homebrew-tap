class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.4.0/impz-darwin-arm64"
      sha256 "0cd0d8f072cf21a74391c28f6b239f89b6166f323baf5453ac979e5da586de7a"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.4.0/impz-darwin-x64"
      sha256 "1b210e60fe208a9093f5c645a0749ca3e8a652cb26c024de82e1557ec5943d38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.4.0/impz-linux-arm64"
      sha256 "90a3e56f2e9c66b6ad7892045d8fcda25833d12202cdabccf61cd4eed5a73ba5"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.4.0/impz-linux-x64"
      sha256 "46ced92e38b02091c019a20a2735670ab16181c6bb4c577fc760d119e686a2c6"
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
