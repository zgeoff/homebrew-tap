class Atc < Formula
  desc "Terminal control tower for coding-agent sessions"
  homepage "https://github.com/zgeoff/atc"
  version "9.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.2.1/atc-darwin-arm64"
      sha256 "fd250077009f12c4bd3172db5416d42a87e649de133d9cf2a807b2ddd8a1ac24"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.2.1/atc-darwin-x64"
      sha256 "afa17cd5f265e98a4aacda3842a4d567069d44186362c89f2a8b35eaf25c0907"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.2.1/atc-linux-arm64"
      sha256 "a5e7349d595d22d914f3ebb589e70418a2caf32072a85c88242a82d2406f1944"
    end
    on_intel do
      url "https://github.com/zgeoff/atc/releases/download/@zgeoff/atc@9.2.1/atc-linux-x64"
      sha256 "c5a702e471d99ac0bb923f2ffb2ac2b6eba73279033711592d7e53b4e041934a"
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
