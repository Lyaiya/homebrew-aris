# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.4.8"
  sha256 arm:          "706f3b77302adad31dae1ea86581927aa5e8e89aae45bff6a0306b824d14960f",
         intel:        "589c8da41ad2fbb28c943522e66ef6d4c0de5ae57fb9a3fe3e91fe38d85ba391",
         arm64_linux:  "d128c400158977a65a95f9de48f852ffd85e3d75ad96a3aa42c91acf4b3c0c7d",
         x86_64_linux: "b1e7f6ef160ff8db2795ea34086a4f147909baa7dc57752845edd3a5276b8631"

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
