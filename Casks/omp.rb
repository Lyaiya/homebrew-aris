# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.8.15"
  sha256 arm:          "248c61b5bb3945ded2bfaff37756dbcbd454532b5ccd2150d0c9248c5fe1a19f",
         intel:        "29d9432bb19aabbf037247552894248057bd0da875f2a98190a38832f34b17ce",
         arm64_linux:  "e5138fbdd53e5c2a2111fe041ee80d3ab764aa31f79322c5c3f5caf97c2cc933",
         x86_64_linux: "22128f20eaf1b28b6970877548485120ce33061d40ef842622f4d532785d0b4e"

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
