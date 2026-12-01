class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "7.16.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.16.1/impz-darwin-arm64"
      sha256 "37fe6a52eec4bf644884a9090d45f1a881c19fc1d6a48e74740c5ec96039acb9"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.16.1/impz-darwin-x64"
      sha256 "35fb769a205c76846fcdf9d643de32fe40a277653e6f82b0d8c4529bdb14d4cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.16.1/impz-linux-arm64"
      sha256 "79020dea8d6a7287045a8e0e5a50159e615fda76ec58adbb51b8e732b7879b1f"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.16.1/impz-linux-x64"
      sha256 "853f67baf44bb20e7694a601a9bdc85536904e8b900c4bf2661fbd4289790f33"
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
