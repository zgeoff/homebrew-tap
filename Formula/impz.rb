class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "7.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.16.0/impz-darwin-arm64"
      sha256 "b6973079a299f50ff52cd71378ae9e1ca35365651b81d724fcce5497746fec06"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.16.0/impz-darwin-x64"
      sha256 "7823dcc102bbac298bd3f6424765792b3fc2c1c486a65dc28309aecf742d5fb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.16.0/impz-linux-arm64"
      sha256 "ec4bbdd3fbc8c7b7c6ef8dfddae6e34f74b917703ed15d4fabd2df8959335020"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.16.0/impz-linux-x64"
      sha256 "88f98b7cf4de2a7b89c5bc64ed7f9141a51aa06951fd439a40c0476ca8ffe215"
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
