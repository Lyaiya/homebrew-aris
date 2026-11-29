# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.3.0"
  sha256 arm:          "4272ebfb50198999c5dce3789f431d680d7be53ca782abe3d08da8e186366d83",
         intel:        "5ff95f2bda3798c1c2e341f2b201ca9d5a87a9a7b4085adfdad1c9a3b959301d",
         arm64_linux:  "4cd48a025a55673ea93d9d041697eed52d8805822a856b50b8e7d0261ed8a7a5",
         x86_64_linux: "426c08121237d300912ae86359bc3d5c56feb52e0b8b2159d7ec782468faed96"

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
