# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.4.1"
  sha256 arm:          "c8539978d3e7d82889252b170f1605b2ad1003315690a8c3568d1337958a1413",
         intel:        "b65c683a646088b3697905fd65ebc0175b4ec662b6e35b88518a45bfe2177e92",
         arm64_linux:  "6bedfa2586156e7afdea5885c994b4f46e9b60369cb044c67d7bdca8e36af320",
         x86_64_linux: "475506912c5973958ceafb8ccfb1a52ef0208a46eb37daf74b726d7faad0a9cc"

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
