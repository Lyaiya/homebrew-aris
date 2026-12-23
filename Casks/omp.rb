# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.8.11"
  sha256 arm:          "f45be173800c2532ede4e2a087c231743b40756c1541b226c3621aac34f8a649",
         intel:        "da6f2afbcc654a9e5a1452d375295122110245aa344beddf1f6288ed403cc988",
         arm64_linux:  "43be50d7614ed50e2cd9f8f8056d26980ec02d0e6836a4aadcf23fa6d7d7b03f",
         x86_64_linux: "9cd33b371410ebbffb362b85fe7243161371a7c3810ce663a2216bc57e8e1936"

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
