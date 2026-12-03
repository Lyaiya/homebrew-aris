# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5437"
  sha256 arm:          "3aaf346cdf42d267eee3be99d30776ae1c02a9f385ae7993528a00e3c2790c50",
         intel:        "e962fbeed6ece2006cc2f0ee05de5dbca87b59f2ccfc7345fca9f9880cc7e532",
         arm64_linux:  "12899dc962a7c3b13d62a99b98c9e11d6eec81b223ea1cb68f97254ae8a08a4b",
         x86_64_linux: "ea5925989d7d48ac842741dc48c9780e13bf608721c1fb16f4206bc277a47761"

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

  conflicts_with cask: ["magpie-cli", "magpie-cli@latest"]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
