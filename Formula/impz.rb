class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.17.0/impz-darwin-arm64"
      sha256 "50407544c26827fba1fbc1f2c72b5b252ba14b6c595dd57ee1991d13ed664dc6"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.17.0/impz-darwin-x64"
      sha256 "fa77c2a1b737c8c57bdde5dd48ebfba3f288838aed6140bc5ee8248e1b73fc89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.17.0/impz-linux-arm64"
      sha256 "7353898e9410039e90714f9bdcb48fa892f561aa89df5abb498f1fb35f6f4b9b"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.17.0/impz-linux-x64"
      sha256 "44ebe80fb2b2c340263b2955d4549aac9081a86a2ed877aaa497a72056073c30"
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
