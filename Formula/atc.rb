class Atc < Formula
  desc "Terminal control tower for coding-agent sessions"
  homepage "https://github.com/zgeoff/atc"
  version "9.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.0.1/atc-darwin-arm64"
      sha256 "9fdf12d3df5add897fbe43feaf9e7bd674c69faa6e1f23938134f6baa86b22fa"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.0.1/atc-darwin-x64"
      sha256 "63cbd14f61655af3c7d365d79a21a4ca8fd3992213a836d7fe5e5007ff20dca3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.0.1/atc-linux-arm64"
      sha256 "3fa8354ae43d428a76362651bab21db83ee5bc2c83594937b264c5615bb87f81"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.0.1/atc-linux-x64"
      sha256 "3fffbf9832f6afd818bccb8f180c86d39c04dd438b870c862c67362cd09f82ea"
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
