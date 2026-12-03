class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.8.0/impz-darwin-arm64"
      sha256 "5f94f746f6694e36a79943231beb7642b7f2b45399e43806affe0eb2916c8678"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.8.0/impz-darwin-x64"
      sha256 "8a357fce5843bc7d16ee5fee91c24fababd32c3f9c336f68f4173ea9a5e80d51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.8.0/impz-linux-arm64"
      sha256 "f0f184718774747236071ae873783aa5bbdc424df64a5e134d5c98867be779f8"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.8.0/impz-linux-x64"
      sha256 "ce7c5dfde9aafdcc95848d1b8f0902d0a1c25f414673fb75cfbe250d17e57892"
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
