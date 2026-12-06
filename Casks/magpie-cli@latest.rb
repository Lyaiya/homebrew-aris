# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5813"
  sha256 arm:          "57bb3d588b98eb2065e2511a48c7c47c4ee2898886930eaaf993934da928d647",
         intel:        "282a9e08c4d7a7a7d0a3935a9223c962609b41a75a6cb7b59dd444f3ef895d01",
         arm64_linux:  "cac1628df04f1160140242dd9bf07271ed5d8b2d569211efe0f54a2e5af2156e",
         x86_64_linux: "f172931a70b8657404ec1a64c2361ff92c5ff34c550ddb8d6ed0cf572e6a7a29"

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
