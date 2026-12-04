# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.4.3"
  sha256 arm:          "a2ed6dedfee33a6d35e56218eeca05f23c226658d6f6da0356ee13a56eaae7be",
         intel:        "de65650ec0e09dac9d0f5ec048da5a5f3e87ce9fb1f3883f50cc8ae7cb73b9d6",
         arm64_linux:  "dde2d414abe6c126945ad2d8fe7c453563f672eeef2b6c837d8af0f8655a4a5c",
         x86_64_linux: "ea713a087e5627cc4aecfba4385e6a47c8f428df85cf1ba61a8ec103e2f7388d"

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
