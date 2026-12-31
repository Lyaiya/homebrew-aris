# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.9.1"
  sha256 arm:          "a4653c878286426d75613f17f7892c5012c99b59ff10eed4fb3712443b6a0a7f",
         intel:        "bf664885052c0990e4ef745e8f2a754915c9f39a47ed46c7bff77cbc8f2b50b3",
         arm64_linux:  "6ad67c90cc729bf432d5d9242c2d217c026f56b1929c85dedddc5e66221ebb86",
         x86_64_linux: "5a6c34dd6c44b823592db6e1d01814e6faa1350ca3789dbe800abf4ff6ea6e46"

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
