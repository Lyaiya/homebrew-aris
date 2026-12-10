# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.4.10"
  sha256 arm:          "d958bb3fa8719de2a32f58a62eb5403ac5a05fd77f90eb9dc14cb6d17bfd3539",
         intel:        "1f290e3e1e8193a0ff2abd4f66722a8a6ed5ff11c9e8526a9b3b59680caae17e",
         arm64_linux:  "87facb00affa126b7e357272223ad080c835178f7ecdcd5bdd992b379d115bf2",
         x86_64_linux: "1c96e9e542a88e4aa71af4b4c2c74066956b96b348a951199bbb437f94c41c18"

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
