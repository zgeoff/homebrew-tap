class Atc < Formula
  desc "Terminal control tower for coding-agent sessions"
  homepage "https://github.com/zgeoff/atc"
  version "9.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.3.0/atc-darwin-arm64"
      sha256 "1607ed0b7436ea75ef9d6821befecd76b5ff80ce09758654ecd8284b622f3eda"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.3.0/atc-darwin-x64"
      sha256 "79e5bf3dba4467897adf986eac1d8c0ce510f8f36fd9932f1b1b0f890ef859f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.3.0/atc-linux-arm64"
      sha256 "7cefb34ce96fffedd5003d07c830822f06cab15557c843ac5f6b46dde8941dc5"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.3.0/atc-linux-x64"
      sha256 "74969838aa7ebefb0a43c6de0c4527c23f6037d9fff928b427b5ccc66b84ede9"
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
