class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "7.14.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.14.1/impz-darwin-arm64"
      sha256 "c3050c3a4426893912c0460e15662c13f436e44e86e025928ccabdf971c05724"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.14.1/impz-darwin-x64"
      sha256 "4e31fe59555516c2da4af88a2459387b2810c9bf49de1622573ec63d76ad7762"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.14.1/impz-linux-arm64"
      sha256 "9036379928495b56d556b673658e0c57a9656e4e321cf7e4a727d8f86b6365bc"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.14.1/impz-linux-x64"
      sha256 "7e276fbad155b5d41a87529efb900d3b313f6cbcfdb94ab443925714ad4ce069"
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
