# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.4.4"
  sha256 arm:          "6a1e00c7cfc55019e4dd064ce34e13743f3425d16dba672d035441e683571e5b",
         intel:        "97117f07850757b26690e6dfe726a74a89eae9dfeae787fe085d12764609d1e3",
         arm64_linux:  "b203832b7a232d50148c4e7b070fb897a09156f1bc9a13111525491c90c59ef6",
         x86_64_linux: "4dd0a99606debdb0cc3bf374583ef687216cf977837d06c6d3cc998ce550f9f6"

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
