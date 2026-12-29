# typed: strict

cask "omp" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "19.8.16"
  sha256 arm:          "468934bbc7aa877ecf4b0a080782631325fd17e8eb0cf8f3080046b23f981b2d",
         intel:        "467322cbff0e313297235a64459429386fbcecce8c5f85afd1ffaabf2c33b31d",
         arm64_linux:  "be61766ad3cb4ec9f4d231571cd60f9ff1d95e089d2992737ab8efe1177fe485",
         x86_64_linux: "98a41b919cf47957d8b69bc08b4616ba3ff1263cb2c54162da6b562f32e358f7"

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
