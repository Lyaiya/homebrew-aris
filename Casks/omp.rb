# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.6.1"
  sha256 arm:          "3c29857a594fd5ebbc56520ca95e6d3ee6f2265733b3d557706e7f19e047a190",
         intel:        "208a6abe1962e86157afaf136c40056ae4053bbe8b7231c316eee1552c3c6f3e",
         arm64_linux:  "c0c5c4c24bbfb9134e600f4514e52ed91bd5e86d2f45cb225aeac5272dc544a7",
         x86_64_linux: "ce184ced5af38482d20be7ae5dabe8080ef175e30c1befe7cd6667887bd255a3"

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
