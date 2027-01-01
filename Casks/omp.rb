# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.9.2"
  sha256 arm:          "59b9fa34f8226dadb83f6989748abc6f0e63dd96e2fced63c958f6a0270ccc65",
         intel:        "35f19c470cbba7cab735f53fd94574562abf5e68f8a47d27daaff2748689941f",
         arm64_linux:  "c1b18d0796227ab69604b309fdb71d92c90fcafb634215636ea34057e82b5996",
         x86_64_linux: "736190070275a4980d27e595ff63cb6a395e4ee938f8d2ab64dff0950708801f"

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
