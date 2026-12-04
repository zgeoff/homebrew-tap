class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.20.0/impz-darwin-arm64"
      sha256 "315ab15b191b2ea1288207322737d7f3346695fdffb64ec8e2803744e6048b48"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.20.0/impz-darwin-x64"
      sha256 "ccf2206cd501787c66348415b3fe0537e3bbf137b786a2813508ae6162e6d0d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.20.0/impz-linux-arm64"
      sha256 "2d085ac5e23d3332375a6b60f6c94f6c444e6fd32bef5808665a5e9c16cd081c"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.20.0/impz-linux-x64"
      sha256 "f1724e1b179a506e15d5a8cbd82da5cabb72358fc6c9c71e2349bafe742a8a65"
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
