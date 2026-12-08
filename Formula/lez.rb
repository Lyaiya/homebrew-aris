# typed: strict

class Lez < Formula
  desc "Modern, fast, and feature-rich replacement for ls"
  homepage "https://github.com/fxrdhan/lez"
  url "https://github.com/fxrdhan/lez/releases/download/v0.30.0/lez_aarch64-apple-darwin.tar.gz"
  sha256 "b0c51bc45d57e2cad8b7916808f8726e6ae2d964d7ca0fa1f05ed94172b0b3fc"
  license "EUPL-1.2"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  resource "completions" do
    url "https://github.com/fxrdhan/lez/releases/download/v0.30.0/completions-v0.30.0.tar.gz"
    sha256 "8f664fc424d7562c5727791bb4c7c6c1ade621cea6ea50a58c611d3e4e5d6fd8"

    livecheck do
      formula :parent
    end
  end

  resource "man" do
    url "https://github.com/fxrdhan/lez/releases/download/v0.30.0/man-v0.30.0.tar.gz"
    sha256 "05d4be26981b2cefd603d6156f215e103eabe36a72a40d368f3407b13a1e4d12"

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
