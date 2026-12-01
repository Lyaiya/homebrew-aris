# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.4.0"
  sha256 arm:          "67b2cce774bd353c4d402a6ea1710ca3050603feeec60c2ac54ad453514bea62",
         intel:        "90ae7c792429986fa153ecaa77549f89585862d27cf33c2feb3f63b0d58a0be6",
         arm64_linux:  "3a4a9be722fcec4831627c53afa1fc69ab18cbe8f3a98b1f3a8b5122425ddec4",
         x86_64_linux: "2f1c455f5c29d349608971fbb0f2b188e94868924fd447ef5107ac43209463f5"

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
