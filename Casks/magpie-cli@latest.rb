# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6027"
  sha256 arm:          "f73ac6ece811aa36a4e7480254a675d7effcb5df5afc55ce543cde57fd14df5f",
         intel:        "7d97e568958fc59016835900e759432eab92951d58b4443aaf9dd571fd6ed18e",
         arm64_linux:  "263df90a588bbd5b815401e11e3253094e8b276f4862eea046b5be85b3fcfd08",
         x86_64_linux: "8ae8279cb18b38ddca2e109f57190b1897deea62b60acf13893e02228a6f4003"

  on_macos do
    depends_on macos: :monterey
  end

  url "https://usemagpie.ai/files/v#{version}/magpie-cli-#{os}-#{arch}"
  name "magpie"
  desc "Terminal-only model gateway for AI coding agents"
  homepage "https://usemagpie.ai/"

  livecheck do
    url "https://usemagpie.ai/api/latest?channel=latest"
    strategy :json do |json|
      json["version"]
    end
  end

  conflicts_with cask: [
    "magpie-cli",
    "magpie-cli@daily",
  ]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
