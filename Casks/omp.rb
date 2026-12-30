# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.9.0"
  sha256 arm:          "6e0f56d78081aedd269e9fe80fa2e21b8729c9a175b21eba3071db4ff8c451eb",
         intel:        "08ec2dd629020529fc50014edf8bd663bd8c37272c1a91986c1b8a5cec4bea01",
         arm64_linux:  "7fddf0afd244832e5320b4007c00464dd5648f1b217579058163006ec5548524",
         x86_64_linux: "567e8faef49761125e8ac6e0e6c02b299c2ca38d9d696f151d130da4d577d142"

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
