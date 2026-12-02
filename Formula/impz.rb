class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.1.0/impz-darwin-arm64"
      sha256 "2c106e0e0a58dd3d05ee3068cb1e1a3efefb42912ac104f92f062dfec08849b1"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.1.0/impz-darwin-x64"
      sha256 "07e17702c5cd7cf7de4f7a2e1c29228713f5cc5d2e6f200d9ff3310af31e9a34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.1.0/impz-linux-arm64"
      sha256 "875383614a06058e179822d281aca38469dc8dfc15350220e45ef613a07177a2"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.1.0/impz-linux-x64"
      sha256 "f9f49421b38bb8a2fb75652270a8bf6a1c881ef95972005e17be8a416d4a6a42"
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
