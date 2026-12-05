class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.24.0/impz-darwin-arm64"
      sha256 "6177cd2dbd96d66077121277e829f20a15bdec05d88dcf1c3729c0c3b9386680"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.24.0/impz-darwin-x64"
      sha256 "b6179bbf1548ed52a3beebda17b018398825732cddd622e599d46f529b329e9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.24.0/impz-linux-arm64"
      sha256 "ab4569e83c03ca6474047a11382cb598c1bbf272497063fc71ab88098f523cd8"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.24.0/impz-linux-x64"
      sha256 "afdb51fd021dd1777151c3a6bfa9db9adbbed3e98098fd217efa1c1459206e1b"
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
