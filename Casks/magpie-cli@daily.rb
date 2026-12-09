# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5959"
  sha256 arm:          "2a7b1cabf5df2f857ef2c6a8cc5cdd4f1891393371a9dc1b0647ae8be065418c",
         intel:        "6b290c675196a8bdc188a35c3460e10b49ce535dc2b8249d91b1ec699ef64d0d",
         arm64_linux:  "c5907aa13e0fbce0ea3f7698572b697553a1281c55fef6875006b3aaa7649cfb",
         x86_64_linux: "7a0b57d114f2dd251a413d571009a4a2810a179dfd926984cc866e2020a76bfc"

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
