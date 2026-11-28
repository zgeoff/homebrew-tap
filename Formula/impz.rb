class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "7.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.10.0/impz-darwin-arm64"
      sha256 "ce5be58c4cf6cafe1a1cce546c318ab719f240ab93927bfa63786c578e50a061"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.10.0/impz-darwin-x64"
      sha256 "10c4629ad509b48eea733bac942d52cecb7a9ac6f13970423465856366e07b87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.10.0/impz-linux-arm64"
      sha256 "a18ff6949f6c8eb8c37b254ada4064bf06d4a5b312c32a13f93881c8ded9137b"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.10.0/impz-linux-x64"
      sha256 "047f5a0c01ebd1075a73cf2abdb3026366128e5f5ceadee36b8df57de0b460ae"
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
