class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.2.0/impz-darwin-arm64"
      sha256 "ff8312acfa2c4df30eae52a47b4f5e6d1d16353985abe33187ac4586b215b292"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.2.0/impz-darwin-x64"
      sha256 "d08ec84ea53d34fa537e195da9d99ea209522940cb771c482e0ee1f9805f6034"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.2.0/impz-linux-arm64"
      sha256 "a2fc26288b05ad74c51dbac983874d0197758f8593591a368a06e57569abfa20"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.2.0/impz-linux-x64"
      sha256 "d15e2f5c69411a005ed6f783b4c2db8b00a188f6e4d66b8ed6ca1863444971c3"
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
