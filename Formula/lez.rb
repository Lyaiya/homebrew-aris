# typed: strict

class Lez < Formula
  desc "Modern, fast, and feature-rich replacement for ls"
  homepage "https://github.com/fxrdhan/lez"
  url "https://github.com/fxrdhan/lez/releases/download/v0.31.0/lez_aarch64-apple-darwin.tar.gz"
  sha256 "09743a0c66a383445d72998c7be4c57030d2f46598c6a4cc3ec17f37e3f23445"
  license "EUPL-1.2"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  resource "completions" do
    url "https://github.com/fxrdhan/lez/releases/download/v0.31.0/completions-v0.31.0.tar.gz"
    sha256 "b70328880aabab6e4fc76133dda98bb7651a9830a1fe48760a8a2c63b70e7926"

    livecheck do
      formula :parent
    end
  end

  resource "man" do
    url "https://github.com/fxrdhan/lez/releases/download/v0.31.0/man-v0.31.0.tar.gz"
    sha256 "7c8e5d40d378c98ca5ad0ba9296372e9fabf19b2bd2898ef8b2e97641410afc4"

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
