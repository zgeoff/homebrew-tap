class Atc < Formula
  desc "Terminal control tower for coding-agent sessions"
  homepage "https://github.com/zgeoff/atc"
  version "9.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.2.0/atc-darwin-arm64"
      sha256 "6a89cec7e40484bf904b3268711b219fb0e6c727af5b859b3f113de0eca7d60e"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.2.0/atc-darwin-x64"
      sha256 "3aef4f7a0ada9b64d3eb3dc78037d5ed174934d1937d1d49c44cf8123fd77ac4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.2.0/atc-linux-arm64"
      sha256 "12ca3520e5ab227fafeaadf954f3c093df58c70c3bbc11250c861c74bbc8ccca"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.2.0/atc-linux-x64"
      sha256 "9e22261f76c83fa70cb11eebb962f3cab2c4971b396df27611558f0ecf1bfab6"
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
