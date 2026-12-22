# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.8.9"
  sha256 arm:          "7b297508471e12078e72c4abd7acf020f106075f8f2d3b28504a3d95a6211678",
         intel:        "1fb6a65f6988077e77ad6d1d5a7f8c305cfca765182427ab4423ae82d5f6cf32",
         arm64_linux:  "40f99ec25878ccbec94a0239f936a0150e2c608f3f57f81775a6554304769748",
         x86_64_linux: "9e7bc1217986edbf40c013fa89b41bced3b8befd427bace736d0aa74415108e9"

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
