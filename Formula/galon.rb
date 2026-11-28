# Homebrew formula of the Galon CLI (standalone binary, no Python needed).
#   brew install galon-ai/tap/galon
class Galon < Formula
  desc "Deploy sites, functions and more to Galon Cloud from the terminal"
  homepage "https://galon.ai"
  version "1.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Galon-AI/galon-cli/releases/download/v1.0.2/galon-1.0.2-darwin-arm64.tar.gz"
      sha256 "af9a72241f0de5f3399a21f3268446fd8ebf61872b3ab12c38935d767370d644"
    end
    on_intel do
      url "https://github.com/Galon-AI/galon-cli/releases/download/v1.0.2/galon-1.0.2-darwin-x64.tar.gz"
      sha256 "930d260df30c7221080159d8f58b2c21e75ea7e810bc079f6186e4492561110c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Galon-AI/galon-cli/releases/download/v1.0.2/galon-1.0.2-linux-arm64.tar.gz"
      sha256 "9dbe9d4fd0638b8a04ea82d01e234b7ea60f95bf25136cb12fc48e108d711080"
    end
    on_intel do
      url "https://github.com/Galon-AI/galon-cli/releases/download/v1.0.2/galon-1.0.2-linux-x64.tar.gz"
      sha256 "04da8376efdb48897d92bac305f2f90f72bd6ac02e3599bbc9f97700ffbc2c71"
    end
  end

  def install
    bin.install "galon"
    generate_completions_from_executable(bin/"galon", "completion", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_equal "galon #{version}", shell_output("#{bin}/galon --version").strip
  end
end
