# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.8.8"
  sha256 arm:          "15df795bb7a5220d33936df5c3696826a134e110a580d38bce32703a4bc3d8ad",
         intel:        "4be907add6403ca2625d4a3e165893cdfbc7c023a3313319609a1d9e97745efb",
         arm64_linux:  "6aed84be2ba49110eaae078edf0b4a7be1e9a7a77a034b0824ebaabcc88e9163",
         x86_64_linux: "a6a53f1c4f9df12cb8d0b26ab323add15ac4e8fb8e1f1f35edfeb81c00d5608b"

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
