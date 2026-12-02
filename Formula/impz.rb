class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.5.0/impz-darwin-arm64"
      sha256 "9b4f3dd848c43604acb7e46eb370bab78874100a5de99933c9c6f79c46fe74ca"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.5.0/impz-darwin-x64"
      sha256 "8484ce94a32012b8820c1bc93e535e51a3ae5459958fcb17af928fec0418a63e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.5.0/impz-linux-arm64"
      sha256 "63a3c06218ab81d5a517cf4386a5522f77b2fea1cd3b8d7689a26f666e217711"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.5.0/impz-linux-x64"
      sha256 "569328240c0e5b68b196d0378789391bdd454fff3280860de403a0a04d353fe2"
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
