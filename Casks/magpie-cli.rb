# typed: strict

cask "magpie-cli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7881"
  sha256 arm:          "d3420d9462057baea893ef1d9ca7a080b25f2140f10372c4984818a372620a31",
         intel:        "66d3008eb7574ac4e468da8a65a08b9f329cf4c50bb945826aeffb8e235133cd",
         arm64_linux:  "026fe212a40e663693994701681cfd303fd62f981219094dc68f553e005647b9",
         x86_64_linux: "4b711536e020f075275d3641f4810c0646608e6323305f2979b80de4f362c857"

  on_macos do
    depends_on macos: :monterey
  end

  url "https://usemagpie.ai/files/v#{version}/magpie-cli-#{os}-#{arch}"
  name "magpie"
  desc "Terminal-only model gateway for AI coding agents"
  homepage "https://usemagpie.ai/"

  livecheck do
    url "https://usemagpie.ai/api/latest?channel=stable"
    strategy :json do |json|
      json["version"]
    end
  end

  conflicts_with cask: [
    "magpie-cli@daily",
    "magpie-cli@latest",
  ]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
