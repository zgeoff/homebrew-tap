class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.0.0/impz-darwin-arm64"
      sha256 "afe346989a7c33769d9b56c27a29a7d77de07c4d77db32c14674ca419c16424b"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.0.0/impz-darwin-x64"
      sha256 "7e8e1b769a749213c572e424811ef224711875531e03c16697188249c3ba9790"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.0.0/impz-linux-arm64"
      sha256 "4c79e023aa4f6f0887f45b62c9fae412a17e1f68268ef8c7449b5c39e6ba8127"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.0.0/impz-linux-x64"
      sha256 "3087420cbeb76a3f529d5d44f6bd3ef61962104abdf9a5ce738cab480e04e843"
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
