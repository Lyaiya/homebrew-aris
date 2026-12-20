# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.8.6"
  sha256 arm:          "de4fa2003e334dcf82eaef09349a62117fb0d822e4d280b785dfa7560f52e26f",
         intel:        "cd9315fb929cfd2028ce9e1538c92184465e6e3fe5ab3b2b8e8ea944f9bc658e",
         arm64_linux:  "f10129bb10f23627e532d045ea83163c5e6d02ed6d9c2579377f43488cc2f1db",
         x86_64_linux: "db61442cb892ff15771242432255121a56adc16f8204dbe0f4fd8dc042e36d14"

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
