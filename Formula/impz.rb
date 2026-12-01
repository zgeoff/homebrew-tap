class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "7.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.15.0/impz-darwin-arm64"
      sha256 "2617377e9fcb988931a10c9daa5be53a536c38654de018d7d172e9a2e6759463"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.15.0/impz-darwin-x64"
      sha256 "0e9183d487eca9db09ae3c10582e490cb03301da1127380a516bc9ff2393bcc9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.15.0/impz-linux-arm64"
      sha256 "ada64b52addddac2f91d971f790644c862efe70b10745394b50f998f73875073"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.15.0/impz-linux-x64"
      sha256 "34676e2a2ee1cf77939675ec085a7230558601ae31e0a6ac2bcd7af1456c0b8f"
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
