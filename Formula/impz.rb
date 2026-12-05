class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.22.0/impz-darwin-arm64"
      sha256 "39bcc52075b05170f33a39eeb7ae5665632dbedc482f065d913f778796a13982"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.22.0/impz-darwin-x64"
      sha256 "ba313597e4c053d4993009c376959b08098af1b2aa20579f47b952b906c27f5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.22.0/impz-linux-arm64"
      sha256 "affb871d695620866cf89cac00335627a5f01a83a075bac0804aae14c723e272"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.22.0/impz-linux-x64"
      sha256 "c03be04f217b7c59a017911ea8887681b6b9d7fe177436f9ec303c15a79dfdb4"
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
