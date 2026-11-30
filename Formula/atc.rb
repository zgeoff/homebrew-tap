class Atc < Formula
  desc "Terminal control tower for coding-agent sessions"
  homepage "https://github.com/zgeoff/atc"
  version "9.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.1.0/atc-darwin-arm64"
      sha256 "3efe6e6560f83d2f5f1cea686506a21d7180511d4df2e0cd1be1b1e124378ad4"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.1.0/atc-darwin-x64"
      sha256 "24b5b677ccc382261b00a10024f5070ae19d845ac8c530a60c4f76ebf5406ad7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.1.0/atc-linux-arm64"
      sha256 "986d7c52aad19e8e0bb3114538434b4dc2e24801dfe361e11a7182576cf13f7a"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.1.0/atc-linux-x64"
      sha256 "2f65ae63cbaa14dcb19bb43586ae842b54913c8eba784ad3aaab6ca7ecc3fb1d"
    end
  end

  def install
    binary = Dir["atc-*"].first
    bin.install binary => "atc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atc --version")
  end
end
