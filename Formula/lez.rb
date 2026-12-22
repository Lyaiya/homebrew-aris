# typed: strict

class Lez < Formula
  desc "Modern, fast, and feature-rich replacement for ls"
  homepage "https://github.com/fxrdhan/lez"
  url "https://github.com/fxrdhan/lez/releases/download/v0.32.0/lez_aarch64-apple-darwin.tar.gz"
  sha256 "4dfba40611095bfc88df68b6edf01bd18bd615fdf4aab6a04fabfdcf2518a4e6"
  license "EUPL-1.2"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  resource "completions" do
    url "https://github.com/fxrdhan/lez/releases/download/v0.32.0/completions-v0.32.0.tar.gz"
    sha256 "2e64a8d777b5fa61e38214b0f2716ed334fbb4b51ba6c6daa2a9fc0efb4dd0ab"

    livecheck do
      formula :parent
    end
  end

  resource "man" do
    url "https://github.com/fxrdhan/lez/releases/download/v0.32.0/man-v0.32.0.tar.gz"
    sha256 "71be634b7b920d37c377988e90433b66518c39a5bf4f6dafd74ddb481a6cc591"

    livecheck do
      formula :parent
    end
  end

  def install
    bin.install "lez"

    executable = bin/"lez"
    if Utils.safe_popen_read("/usr/bin/xattr", executable).lines(chomp: true).include?("com.apple.quarantine")
      system "/usr/bin/xattr", "-d", "com.apple.quarantine", executable
    end

    resource("completions").stage do
      bash_completion.install "lez"
      zsh_completion.install "_lez"
      fish_completion.install "lez.fish"
      pwsh_completion.install "_lez.ps1"
    end

    resource("man").stage do
      man1.install "lez.1"
      man5.install "lez_colors.5", "lez_colors-explanation.5"
    end
  end

  test do
    assert_match(/^v#{Regexp.escape(version.to_s)}\b/, shell_output("#{bin}/lez --version"))
  end
end
