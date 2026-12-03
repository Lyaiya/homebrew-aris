# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5480"
  sha256 arm:          "6fdc064d1fdcceb663173c2aee2b2bc755b42be4b1af4f60ebd162a94104b716",
         intel:        "8f00fa88b6acd2da6118ae961a2b7c299acf6bd9a1b1e71b56c0680603bd112b",
         arm64_linux:  "568961a5424719609c839567d9aacdfbd2809846c933e4c714218062fb1ea94c",
         x86_64_linux: "316dce41cbd4bbadc2f28e7e24fa3078243c7aabde84393d99dca4b8acaa15c0"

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

  conflicts_with cask: ["magpie-cli", "magpie-cli@daily"]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
