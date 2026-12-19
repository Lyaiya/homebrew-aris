# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.8.4"
  sha256 arm:          "cf46730001de879bbceafdfbd7f1d915bf09ba3be5df55bb8c8eee8b42687bc8",
         intel:        "021753ec6ba30583866f1c2026594f0779ca9ddc99cf3a88a705e545fd299014",
         arm64_linux:  "11d822b7dbb90ccd947cd400f9349cbd6bddf622cf1f8f0471cbc07e9744306e",
         x86_64_linux: "b98d5e0703efd79d47f9fd6ee1249177a2461470297d1c7826a8dbbc0e24161a"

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
