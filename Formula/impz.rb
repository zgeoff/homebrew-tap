class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "7.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.9.0/impz-darwin-arm64"
      sha256 "477bc90e25bc19747fd2668548867786455017c018a6f5b338016b872535c180"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.9.0/impz-darwin-x64"
      sha256 "4542b29726e03933762a02f0722f59260166cfb1c4067ce5348224ba90a66adc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.9.0/impz-linux-arm64"
      sha256 "29fe4715bceb2f9ddfe28ef4dbdd240f19fcc3cfc0a17d1efbae3e55f6454e9a"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.9.0/impz-linux-x64"
      sha256 "dcef9599c0ddf113fa294f0931544b5237824d3177c5fcc08a4c4acb6a264cfb"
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
