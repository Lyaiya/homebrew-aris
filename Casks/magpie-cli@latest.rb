# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7734"
  sha256 arm:          "a5687bd82afe15cd93f5f3026dc0a16c253474e19e042284df2ca66f5d68f1ef",
         intel:        "8972fb9868766289199b95666e2796c27114900061d4fd9957dd982502008575",
         arm64_linux:  "c680a1d895cdf788ebeca51185c286425bd30ac97045239356294bfcee2a1428",
         x86_64_linux: "70d23bad9c315508c015fdbab193a90ebd6cb8104e39ad69e26bb3d1e300882b"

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
