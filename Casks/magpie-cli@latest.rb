# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5593"
  sha256 arm:          "4cfa9a07998eef2e327e27629620f4c06a4a3baa91d4dbe42ea6e9313505f3b5",
         intel:        "47f83c5f641edc39166221a37c12d251a11b7eab4ffd6e0c64076cd2156fc77a",
         arm64_linux:  "920544fb11d8faebe7eb4f1aea07727a23b7d90722ac6c3db700682f47ac869f",
         x86_64_linux: "bd6da88c87b6a408ae282ef0020164ef4f897e18e200c6ba15feae123f89dd36"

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
