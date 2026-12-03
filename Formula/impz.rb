class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.10.0/impz-darwin-arm64"
      sha256 "dac90a3bb507b57b7da85fe56eacf947abc3924b2df18577d26288fff0311a5e"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.10.0/impz-darwin-x64"
      sha256 "a468ffa3476c67d5f642bf750b5a2c51971fb5e7e2f3e8610943cda12f3493a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.10.0/impz-linux-arm64"
      sha256 "26b131d39495bb68ab7b4f0d095600a593b2cb5983b9c0f8cc13d76a9da45369"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.10.0/impz-linux-x64"
      sha256 "db2ca93a9e1ab71ef1a88958f72f3191f468f270b5e1e96c2f3a439fba49e91e"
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
