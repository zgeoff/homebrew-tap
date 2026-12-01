class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "7.14.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.14.2/impz-darwin-arm64"
      sha256 "c46223770f36335ab587f80c0ff6a238e6458d004d63683327f3376df49194f9"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.14.2/impz-darwin-x64"
      sha256 "aaf4c226b3e6d1a877e57b3e4da1a232edf7f1280aebdfde63fce7cbdc9a9202"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.14.2/impz-linux-arm64"
      sha256 "1d4e0b8bc99f55fc62d8b8bc92f5f49ad8728464aa18a876d056047f20c92c0e"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.14.2/impz-linux-x64"
      sha256 "d7435bb189d750a3ae463da0ee93bf41b289bd29dff848903f215caa22dc3049"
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
