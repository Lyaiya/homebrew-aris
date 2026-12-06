# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.4.7"
  sha256 arm:          "66e1c2ce221826f0b684eb4e4e1c412eac119de7da5b6541c296450d63b18fa9",
         intel:        "ee18f7a2b37424d59efc1092eed14e2fdefe03197cb20df277ea0082f3c4684c",
         arm64_linux:  "494bce0722a53ebf7e48e16c6adc0c86740b598cafb3a7e90fd1898e4b11af14",
         x86_64_linux: "74587bb885e02a175dd1b1764673ec3b7b4ae3eaefd157fdfb1caed672d57276"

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
