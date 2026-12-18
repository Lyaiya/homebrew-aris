# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.8.1"
  sha256 arm:          "7aa89b610053a585e8b5771dd8c7df030a17fb1c121d2650b0fd76628f03f011",
         intel:        "739e13ab8993269b491ade83dcd857b0233674ec9c9b11ca04b6dd0a9b432c69",
         arm64_linux:  "f2d759f88b2772c9f6c3b6aff0497f7385de96ab06e56f713da9436a31a5cfd9",
         x86_64_linux: "b6e99a87cb1f772f01a340c24b2e67d778a10928d3ba28191b42ed1a1130ab00"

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
