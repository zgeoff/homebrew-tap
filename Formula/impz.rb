class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.9.0/impz-darwin-arm64"
      sha256 "75f5f8fb8ba458ff8fbbdd2418920c5eab137d32866e55915c23a13dccbcdff4"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.9.0/impz-darwin-x64"
      sha256 "15be060747d602f803b7daec6fd31b43cf8829c4575154e546ca03fe772d215f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.9.0/impz-linux-arm64"
      sha256 "8d37a0b93950b63755358e72d0f244c79da7f87ff4793b0789e1ce98f772daa6"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.9.0/impz-linux-x64"
      sha256 "58ac974f9e0d2adfc6aae48d4ebc2bae4c4b08e45998fd7f63252530a419db42"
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
