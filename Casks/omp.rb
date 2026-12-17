# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.7.1"
  sha256 arm:          "76f34ddc48efe4e11a209a64fab5ee81e74e7307fe3391da0694637fa9d7d507",
         intel:        "4c4dc1eeacd2513633b47d16b3e56f35b03f645bfc3f0f20cbaf40d1c8015714",
         arm64_linux:  "b0a48fe3b18b61249f063d5a53c2fd82c148028a2fd681250c9cef7efaacb942",
         x86_64_linux: "1089af270361ddbd299e1a0720dc5c428cf237529cc991af968eb3c83f930f1d"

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
