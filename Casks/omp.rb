# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.8.10"
  sha256 arm:          "d1f9d5c92ebd94067384b6504381597d59c90dbea46553f9a3b061969f039918",
         intel:        "2f7bd49f11e03193e14724730bc44c9238947d7f7570738c6245059ff1fa534d",
         arm64_linux:  "d96c86fbcbaf46b0b226b9977aa88bf27e85e63614d0a2b7ef08cb07d30a587b",
         x86_64_linux: "844408ef5a4cc0c269b20430fd7531d855abd38bc530f31181895330233fbdec"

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
