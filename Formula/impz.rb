class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.13.0/impz-darwin-arm64"
      sha256 "19af127639b3cda2b69a6fc47006ff6881617e5ebc9d0bb1c71d731fdb7bc8bf"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.13.0/impz-darwin-x64"
      sha256 "53bc4d3a7e95224e3e837d0e0f46973369dc8d9a60a9613e22b245aa50bb2013"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.13.0/impz-linux-arm64"
      sha256 "af8dc172f33558ac2cece1b6402534f4d11e98ec1eb852fa9e7027b27b9b54ae"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.13.0/impz-linux-x64"
      sha256 "926a47e02a0559c76ee673233cb7b45a9f93be883e532b2d67c4a034f3672e52"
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
