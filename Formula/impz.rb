class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.14.0/impz-darwin-arm64"
      sha256 "8c9608c2d74ed00cf2e67530c8717778e17c7d72994d80b723b0db6925e7c484"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.14.0/impz-darwin-x64"
      sha256 "29fdfb4e0ca039decb2c6865f15a8cdb6e414b6199319b38bc4d75308e6d071e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.14.0/impz-linux-arm64"
      sha256 "e8c132f872ed55068307046f93ba21cb0ef38845d2f0584f8ab303621fe2fb3c"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.14.0/impz-linux-x64"
      sha256 "cb269628ec2e798750fbffc07bc2e3834ccce85a20aeb7f0c6bfc69868247d31"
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
