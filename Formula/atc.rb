class Atc < Formula
  desc "Terminal control tower for coding-agent sessions"
  homepage "https://github.com/zgeoff/atc"
  version "9.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.3.0/atc-darwin-arm64"
      sha256 "11a208e455b1b43f13f5fd55adad2d49be542d8811596869a1490e4d26c1e7d6"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.3.0/atc-darwin-x64"
      sha256 "0490b89292858db4f387bc162679e714bcadb664952f9940938fa9c047f3b754"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.3.0/atc-linux-arm64"
      sha256 "b602b300c469daa6fc295e2618eb1d97d8fbf2dd05b484c3c0b29f9f9ffdfe64"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.3.0/atc-linux-x64"
      sha256 "cb19811ec32910ffc185a94eadcf0ce470a9b1677cfa48e4cd6d510a01d2a75d"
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
