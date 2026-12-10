# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.4.11"
  sha256 arm:          "b2cb2aed409ab30401184704272f90d4d924cc0b0f8f51867a182d90df60c5a5",
         intel:        "dcc0dad42eb01df9704f6ba697c2cc56d15b1e439d492ff77d3df7eaa3aae07d",
         arm64_linux:  "ec7a53418562a4975026276d9c6750a81cf1cc2570071a5def56a0110afe6566",
         x86_64_linux: "677e13a5741fbb7b5485799f90e2c5493d3aec9cc22ccb98bd8fe81cdac344e7"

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
