class Atc < Formula
  desc "Terminal control tower for coding-agent sessions"
  homepage "https://github.com/zgeoff/atc"
  version "9.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.3.0/atc-darwin-arm64"
      sha256 "2bea53188c0868ca848e79c59efa5eec4b25cb7ffbdf6dad512dcaf319967062"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.3.0/atc-darwin-x64"
      sha256 "76874076175066d19b706149642574cbef78f3302757ddfa8f9efabed062f3d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.3.0/atc-linux-arm64"
      sha256 "90150780d3fb65556de92ab56642d6c83db0aa596fd84babf7f6a88afad9c5b7"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.3.0/atc-linux-x64"
      sha256 "625f5ab5ca72879315a98eafdcba4450a3a4f7f4005d223c7c288585d632c1a5"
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
