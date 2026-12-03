class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.19.0/impz-darwin-arm64"
      sha256 "888113380b31e394c614fbda7fd73c8c8950a6a3aa2d0cd71bbbfbf5d1d3b1c5"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.19.0/impz-darwin-x64"
      sha256 "bf81e1677f4ef6f043ed9655942602a12a954d5bb9de7a90f90a52dfc7b8dfce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.19.0/impz-linux-arm64"
      sha256 "24cffdebfc0b0cb10029d5c5cd84aa50905891d81cc1bafe68581cd33f7ca4e8"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.19.0/impz-linux-x64"
      sha256 "06e5c74be4a6ae02f919a59fa7493100c9be7fa5717cb0bf816da954b41c2124"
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
