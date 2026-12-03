class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.16.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.16.1/impz-darwin-arm64"
      sha256 "cc339e746c9488dc8939d30e9a1f3ce4023885c0fa119b8308d81f6d34082483"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.16.1/impz-darwin-x64"
      sha256 "7de802e024774ee56d0f5eb4e66af81ffcbb7b9b6780cf7dc818f7af6c62b815"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.16.1/impz-linux-arm64"
      sha256 "337f0cce01882ec70ba47fb2e23e8f4b4af702edc38b7082dee0641148cbb3f5"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.16.1/impz-linux-x64"
      sha256 "5b7f4eb7200d2c39175148e1bd18a4293a89360711e5e6878f4d614019a987fd"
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
