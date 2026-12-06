# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5853"
  sha256 arm:          "48cfc22514af6aba1c708a4fdd4df48a1cdf69de322b3af34a9411d0494f4327",
         intel:        "f0c407a1dd15d7394e02ccd68843f978f19b00291074f625cfa1656b08671d66",
         arm64_linux:  "0092a306e39f3edac353486eac5fbf55d1f9b5f9c271215ddb7e1e7291e8a4e3",
         x86_64_linux: "f49005755c1c2dbcd8d7de31b9d0233fe31de98f8ad4f08eb0d90b5d0875dece"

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
