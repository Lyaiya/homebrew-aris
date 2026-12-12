# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.5.1"
  sha256 arm:          "1aed978fbff8fe8e735f0be59574be14ed9731037dfce09c16c9470ca974401f",
         intel:        "8e1867dadaf86c2249ef1cf42455726f505d9208ca051396da17418013ac4298",
         arm64_linux:  "0ef2dd64f3e450be8bd8afaec574779296d7c38abff2cb43c393d434d6332dda",
         x86_64_linux: "c87d455208e2bb0787f5ede29384272aff0b1be833fe303cc53c0d494a893148"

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
