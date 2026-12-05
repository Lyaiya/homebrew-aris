# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.4.5"
  sha256 arm:          "4b3d1e655a218a5463fcb8f3edefb4a68b3373caac4882bae3798fce4503ac6d",
         intel:        "b5d969d704fcb4864db8847020110031bd07c1989452a7d9f99b7ffdbe6549c1",
         arm64_linux:  "36a160d63a9409cc2d255355d66e120918f33db7246183e7d302312260db85dd",
         x86_64_linux: "2c43c6c31b363462bd03127f29a9ae6a855d9ebb678680f076b34dfd253bb7f0"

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
