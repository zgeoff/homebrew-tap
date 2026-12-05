class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.23.0/impz-darwin-arm64"
      sha256 "bef4bb549f2db410b03187c44919a3c6a2c5138beb29e93e912532ea5b025f8b"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.23.0/impz-darwin-x64"
      sha256 "a0425e5314e1b8c7d25f43dbad58ab5209692aeef9c62717de6790a5811e710a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.23.0/impz-linux-arm64"
      sha256 "1356c21b960d6ce27026afea8bc8dd8a3043c41c736f582d6a2de6140315d2b0"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.23.0/impz-linux-x64"
      sha256 "d8bc4259cc0f3540409949b7190a10109b8d6646be57606cb8b4518269d1b985"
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
