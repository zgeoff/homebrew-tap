class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.11.0/impz-darwin-arm64"
      sha256 "77e8d623c0b35d5e6846c3329d014f0804d13044c4bbafe7ce13597626a74a3e"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.11.0/impz-darwin-x64"
      sha256 "2524c17f3eb49ce1284fd673a62d7c6033bfedcbaba51a648fc336bb9a874b49"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.11.0/impz-linux-arm64"
      sha256 "26b08e38d365c76351aa00bb6846372fbe85c35674796c10dfcb655545ba13a8"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.11.0/impz-linux-x64"
      sha256 "b49bbb0ed260a16a1339ece44efbc0830022636eaae54865857fb4e8d9978584"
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
