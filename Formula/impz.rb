class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.7.0/impz-darwin-arm64"
      sha256 "a3da53e0accb3adf6115ce13be89509087c57daf9c9f2f1eed1ec17cec6ed7ee"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.7.0/impz-darwin-x64"
      sha256 "51cf37d3c7c2cb5f5bd3a67a243e4097124a1be017b6ac44b10fcc120f5da735"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.7.0/impz-linux-arm64"
      sha256 "4de3294950a919fd8b4646defc1627df4503d4c90510698d1ae799db4b81f20b"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.7.0/impz-linux-x64"
      sha256 "3c55f938514810b8423189c6731cb14b861133e687dcb7b1dc906eef5ad85452"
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
