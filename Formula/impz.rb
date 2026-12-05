class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.21.0/impz-darwin-arm64"
      sha256 "951b28a8c40137cd888d6ffc2162bf7588a4bbff637d44ed6c3a5b57776059ed"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.21.0/impz-darwin-x64"
      sha256 "a2ef48aa12cfb01668acd36adbabcdeb2937b7acabddda8c777b9d47ad3ee0b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.21.0/impz-linux-arm64"
      sha256 "b1dd8eb3d77a372581f167774d40a355b8f75631966cfc158e83a1ddadb187ae"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.21.0/impz-linux-x64"
      sha256 "116bb759dfa710f16879dce69221e33271d52d59ad3fe519fa49ca6957857bf0"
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
