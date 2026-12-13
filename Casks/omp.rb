# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.6.0"
  sha256 arm:          "7766357b8afc38f3954371b4f873aad4cab09b85c441713bada035c3ad37e453",
         intel:        "02651abca8ca3d324f486889948958743f288903e3b4583b2097c65764d6d5d8",
         arm64_linux:  "dbb26b44da4a7ac87ce24fd83df46da4b735a43a9c873782c2fda9b29fb33172",
         x86_64_linux: "7e2a5ce837f9924b7f7f3fbd5f74577fdccf08f97e42876d4481472e27c26d7c"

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
