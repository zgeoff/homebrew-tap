class Atc < Formula
  desc "Terminal control tower for coding-agent sessions"
  homepage "https://github.com/zgeoff/atc"
  version "9.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.0.0/atc-darwin-arm64"
      sha256 "e46046a00747e1f34ae66bb3358a12a7426efee126f2e9ff5e4c4da32773aec0"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.0.0/atc-darwin-x64"
      sha256 "2d42fbca1203b6e62ad08ed629b5e9c0fa27978e42cd95f6fda4c6b112d2394b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.0.0/atc-linux-arm64"
      sha256 "f51e1d77cae7ce09411e9c08296995c1cf5c7e164e637144c307d14b547db615"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.0.0/atc-linux-x64"
      sha256 "d2e2c094fcf9990a6c94a6f317ce07ff3f8bc719ff52946c7d3efd4d2b9ed27d"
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
