class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.18.0/impz-darwin-arm64"
      sha256 "50a76bd6dd851ec00f497a3998ac322f307f387e682480bef456a5863e092d27"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.18.0/impz-darwin-x64"
      sha256 "fefcdb42f9517ba1b8a1a5c133c64f52f71dfe4a732e8a95a650f5f5071ed0b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.18.0/impz-linux-arm64"
      sha256 "60327df7b52aabb3187bc5d8f4d7df0344d1ce691c0beb2143d205667826444c"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.18.0/impz-linux-x64"
      sha256 "d2a376bddece6431bb2e8e8ff192bb43ba52587029c33f7f2ce5bc706b5fa94a"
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
