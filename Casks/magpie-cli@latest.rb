# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6654"
  sha256 arm:          "b8d5d8a642c47dfa2bc156d40f14e5089e0455d742868fd776f06d1b753c55fd",
         intel:        "e0c4efb31ba98d90dc9cc0c3de68efcc48a1c9cae8a068917b907da013635c17",
         arm64_linux:  "8a7ed62951b307fc69e1f5b8bd32a5401fda427b08cbd7b13363af09c932fb86",
         x86_64_linux: "f0ae9ea92a0a691a0e950dbc99dc18749589d6239d1ab50ad796c5ff58f16be5"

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
