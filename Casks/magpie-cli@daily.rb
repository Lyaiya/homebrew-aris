# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.8001"
  sha256 arm:          "077e5a5b6c5ae4ce5a75c7683348b03ac105742e29e7285d99195afdd6c88f24",
         intel:        "08729ed27fc5c7a9f9871dce14701555e351348c6075833aab87e60738aea24c",
         arm64_linux:  "e0e3ea9132218d0bff426e375d550f24c1f639d982cb98f55fe48df3ef77cde2",
         x86_64_linux: "bf0f9655704171dc18fa6c142740c11ca4110c25acbbe4bb01694406c6e4b034"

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
