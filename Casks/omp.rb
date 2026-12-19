# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.8.3"
  sha256 arm:          "50354d1121e3ee41b79b9144f11917e7449c6325a7b8aa614c7ee14a59365815",
         intel:        "c6fe06ecd904989a09a638dc5e57bb610f734afd41d2621039054e04ed65b95d",
         arm64_linux:  "a53796a10d6b9396958cbc1c94bac9a6b91153402a1e1cc38158d01743784d9f",
         x86_64_linux: "9496eb5cf7f6ebea6efb622eba11f492569fbbd7e44094770913f5262278c777"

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
