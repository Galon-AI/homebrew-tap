# Homebrew formula of the Galon CLI (standalone binary, no Python needed).
#   brew install galon-ai/tap/galon
class Galon < Formula
  desc "Deploy sites, functions and more to Galon Cloud from the terminal"
  homepage "https://galon.ai"
  version "1.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Galon-AI/galon-cli/releases/download/v1.0.3/galon-1.0.3-darwin-arm64.tar.gz"
      sha256 "07a36c2323701606057cb6f4c99d31bea5795d74f2047b26a8328923ea8ba0ec"
    end
    on_intel do
      url "https://github.com/Galon-AI/galon-cli/releases/download/v1.0.3/galon-1.0.3-darwin-x64.tar.gz"
      sha256 "d222bf9a49431fe6bacd5f771500e929738f621c6cecf85b00d9b9a1c91892b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Galon-AI/galon-cli/releases/download/v1.0.3/galon-1.0.3-linux-arm64.tar.gz"
      sha256 "6540c08f34fade2f4d5199652e1e3ebbcaf658d33e7eaac51aab112fb564a018"
    end
    on_intel do
      url "https://github.com/Galon-AI/galon-cli/releases/download/v1.0.3/galon-1.0.3-linux-x64.tar.gz"
      sha256 "8859aa0f721389ceebb65484cc8aae336fc94ba0a1795b08941a8e5b2ec561b7"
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
