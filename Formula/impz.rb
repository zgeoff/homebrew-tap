class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "7.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.14.0/impz-darwin-arm64"
      sha256 "dfc5f7a68bbd9b367820cafd3d1e4d897dbcbc243b62461a1f7d824eec531799"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.14.0/impz-darwin-x64"
      sha256 "46236d4dbe09cbb9efe7d22d741e1296fdc688c8c30bcc53a60b7ef7123541a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v7.14.0/impz-linux-arm64"
      sha256 "d2a08d96349369574de7efb8a2b51e9c8aac31ecd28ebefaa691bdabc6830ae2"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v7.14.0/impz-linux-x64"
      sha256 "861699f716e643cbe9ce16a217abb80518a0c085a66237e6c3a034b13b74cb9d"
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
