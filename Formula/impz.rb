class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.20.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.20.1/impz-darwin-arm64"
      sha256 "b57da5c3236b96c147347b92aef50ff04a368c1dc6c31d065bf5f5984904aa21"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.20.1/impz-darwin-x64"
      sha256 "d7adfc0bec083c2447d307d22c35db3c95925955f2242ab23cd02ce020920fd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.20.1/impz-linux-arm64"
      sha256 "713ae251aa828b00d76fe2441db8396bf05df7bb83efa333e73197d6c3a5c873"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.20.1/impz-linux-x64"
      sha256 "cdde48792bd3c8ce8a54fd5769c79f05f9b97fe10517137052bbbd15abc013dd"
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
