class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "7.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.12.0/impz-darwin-arm64"
      sha256 "421788038b970b0ceb0815de3e6ac42abfce440e550733f6446eea4ae74c6e78"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.12.0/impz-darwin-x64"
      sha256 "120dd2b21e9f439577a10e9c095ab2f572b762d0f61b94cf72c44e4460b95aca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.12.0/impz-linux-arm64"
      sha256 "f1f8cbc4039dcc4dc8aca65913cc1fadbd8205f08e71e90bd7e75a2b93ea22e6"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.12.0/impz-linux-x64"
      sha256 "faff2460aa37bf96167fea3f040ddd2662f68ec4460385c17391c933f2071e79"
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
