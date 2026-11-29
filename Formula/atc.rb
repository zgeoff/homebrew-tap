class Atc < Formula
  desc "Terminal control tower for coding-agent sessions"
  homepage "https://github.com/zgeoff/atc"
  version "9.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.0.2/atc-darwin-arm64"
      sha256 "9282ab72e5f674141c06f8d5f2499e519015c48f8a9da7a93e6819f475426418"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.0.2/atc-darwin-x64"
      sha256 "6371b000a04c0153c5381a29cc7ff6a98786b4a7150e52742d9911f095d90ba6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.0.2/atc-linux-arm64"
      sha256 "27982715d2cf12b8fb0f960919fb267bf28d223b25c4b7d5b09d4f8fbaefe6fe"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.0.2/atc-linux-x64"
      sha256 "7974c102a7695ffaf28cf869ec9d287c685d24f9958f0c0498e34d1d3e65c9e3"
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
