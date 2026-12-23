# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.8.12"
  sha256 arm:          "52a289612096f0f69e5cea2454a38d2b54a2950dbfa5776afc8ca36a1a8d833c",
         intel:        "98c07d1fe501b331352ee2a3c771bed14038f6ae0f63cbdf04143d9d20f01127",
         arm64_linux:  "94e73e23e5f2bf6d937ad208cbb5c377f99223c9557bfef2b5943287dde296c0",
         x86_64_linux: "061ec1c776ecea3e24ee8b790aee7ee4e1f5280d9a0bacb73bf34ba3e3bb6892"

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
