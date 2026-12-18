# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.8.2"
  sha256 arm:          "61591508ef698dbf9c6c1a88873187a98c7ad61d0874bab2812cdb2e7ca4e943",
         intel:        "6722849b9e02bb5928228b3370ef34bcddd448fa9818b804b3ccb0ad5b58d23a",
         arm64_linux:  "72fb23721a093fe9c80c99f75348f9e1360866f940bc12b8286a6671dfdd1422",
         x86_64_linux: "785fbbe9463831d1e5848def84c1f14d5170698347b7f0bb68900c063fcb3c19"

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
