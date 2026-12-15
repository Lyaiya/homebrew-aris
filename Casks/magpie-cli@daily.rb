# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6465"
  sha256 arm:          "8c55255a52cf97630906fbb812ddd8b49d12b418245f0a7d7d391bb1a3b647f7",
         intel:        "854c823efaff093fd7e094432084ad0ace5f2cacff561d723d530a6ab4700426",
         arm64_linux:  "dd9fa87738535e6b4c3b63700d7987cccc917e546f9cae9f765ce03bacf40a96",
         x86_64_linux: "2c9dbd94fabc50ea5836a7cac886be38244b69d3e4583edcf1c79265b51f2160"

  on_macos do
    depends_on macos: :monterey
  end

  url "https://usemagpie.ai/files/v#{version}/magpie-cli-#{os}-#{arch}"
  name "magpie"
  desc "Terminal-only model gateway for AI coding agents"
  homepage "https://usemagpie.ai/"

  livecheck do
    url "https://usemagpie.ai/api/latest?channel=daily"
    strategy :json do |json|
      json["version"]
    end
  end

  conflicts_with cask: [
    "magpie-cli",
    "magpie-cli@latest",
  ]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
