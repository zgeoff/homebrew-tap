class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.12.0/impz-darwin-arm64"
      sha256 "4e11a6af95e8d7a84c97e42ff32150783500fd9b7bb4a2ed55974b736e8a4445"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.12.0/impz-darwin-x64"
      sha256 "21f13c467e014622ab3bbe79f9cf06cc515af9f72278254fbcc7c28be8a268e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.12.0/impz-linux-arm64"
      sha256 "35b808f4776825362d92e31c627575399151c26acc0d9069d87d1368644008a6"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.12.0/impz-linux-x64"
      sha256 "91a346a5d21239c3988a7bfc4f2463dde570355956d2d24ffabd7a4804ddffd8"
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
