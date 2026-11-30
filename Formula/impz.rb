class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "7.13.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.13.1/impz-darwin-arm64"
      sha256 "0ab57e7e03f1735702e5ab0020fd2f43fe15800dd296c34472fe8709bca88931"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.13.1/impz-darwin-x64"
      sha256 "f998d0687c395df415eeaf3bc2d431dff44c902dfa4e99981c9c3f5b898711ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.13.1/impz-linux-arm64"
      sha256 "cf42356a21a8d83a9f50975f694c6a424193c18b3709938f0754051cf16661d7"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.13.1/impz-linux-x64"
      sha256 "f897697ca9f10024d10bea581fd1d6951bc5b9d873226f132ab5022357d4448d"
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
