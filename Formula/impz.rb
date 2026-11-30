class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "7.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.13.0/impz-darwin-arm64"
      sha256 "83623f90d04f02cc0d1502f4dd8279d301bcc79aa114530df91657c75d742b2d"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.13.0/impz-darwin-x64"
      sha256 "3f795f85f95b52b0d83fefdf9b96ad334065cac870ccee0a0542676759414122"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.13.0/impz-linux-arm64"
      sha256 "79657ad2909d985433d64aff01392815e3cc5a8c791612cf772a089ae4ffd4b3"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.13.0/impz-linux-x64"
      sha256 "0649d12e2e17dd72dd45aed25fb77a96866382511e83a138757aab6c19c9ab49"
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
