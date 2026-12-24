# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.8.14"
  sha256 arm:          "47c2af460568b8cab892eae098e7580044b381178ff5e7bf6176e1ae2679dc8d",
         intel:        "0c148e2de214f04cf3396e202ef3ba41c83b348796ce976ac96d07899d71c385",
         arm64_linux:  "443d295404a20375635343310c8d74aa1edb95f807e10b70ff26416da48a2432",
         x86_64_linux: "91383cac9bee60ff5c4c8434a4121766828c4b1e2639c5ef4e0a85637c6a725a"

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
