# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.5.0"
  sha256 arm:          "e2db3221f66bdd5651dde165d12a9a3d966e20bf90e3dd090ed66c1ae4684023",
         intel:        "f874fc8320d3c27ffd5f59519b7d583ad481f305dd2d1a97c7595c90968a8a4e",
         arm64_linux:  "133f47568ac5cdaa4490f1b4b4a62766a11f94d8674902efa518efcf77cc0345",
         x86_64_linux: "121da09c31e57240efcad8d0de15bbd0f6274b8dc662eba7e37821d1f03424c9"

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
