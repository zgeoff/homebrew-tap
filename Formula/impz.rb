class Impz < Formula
  desc "CLI for impd: persistent Linux microVMs that sleep when idle"
  homepage "https://github.com/zgeoff/impz"
  version "8.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.25.0/impz-darwin-arm64"
      sha256 "da1a465341a6a828ecd8620590a3dfba1f483f8bd0bc32556950c705c1cc3488"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.25.0/impz-darwin-x64"
      sha256 "9c44d2b7b481e283d838ef4402992ea7e4b6fb2f7333e8a780e073e41c451760"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zgeoff/impz/releases/download/v8.25.0/impz-linux-arm64"
      sha256 "21fcc64e88302cec142344bb1bbd8f1c320f4be2e3d3f11148c0010aebe1972e"
    end
    on_intel do
      url "https://github.com/zgeoff/impz/releases/download/v8.25.0/impz-linux-x64"
      sha256 "fd175a31b4c12da083d63c8c6a5dc370f0560331e41165cb6accc4a273853388"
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
