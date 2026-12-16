# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.7.0"
  sha256 arm:          "f392147ef836de1982375d83b3449bf394fcadef0f5b849c008e660e17aea6ab",
         intel:        "991ef3092f50100ccf9d70f42f01a52cd5f5b6f33e0cb5caf0b3a5451dabbe2a",
         arm64_linux:  "00f305e4c1f233ff96893ed0c2483a00caa2b73277da087e3d6284c4c9372435",
         x86_64_linux: "105989583211dddb13a9c56c0e671f380e33f15ab7f7e4a04250e7eaa441a216"

  url "https://github.com/can1357/oh-my-pi/releases/download/v#{version}/omp-#{os}-#{arch}"
  name "Oh My Pi"
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  container type: :naked

  rename "omp-#{os}-#{arch}", "omp"

  binary "omp"
  generate_completions_from_executable "omp", "completions"

  zap rmdir: "~/.omp"
end
