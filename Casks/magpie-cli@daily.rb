# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5052"
  sha256 arm:          "4f4a4fa4da94442964439de4b4479ed634088a2e87520d10ec6357685f6f243d",
         intel:        "c071e05fbc0db036b94ca5bcf65f1c8ee944a01f5298d255a5d3e7e9953e4b27",
         arm64_linux:  "46a72716716ccff6b58dc67b893ef2917d14ac534b7a08f1cb97b1da66e4c4ba",
         x86_64_linux: "3cef5e3bce646998d29ecf6470b49bf3f7413f5621584faddf5375792c7e24f7"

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
