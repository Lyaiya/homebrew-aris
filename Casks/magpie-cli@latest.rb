# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5332"
  sha256 arm:          "a9b5a42e2d79e5b2b5cb9d748e99e86642755f84e6531f72cec98fcba50d844e",
         intel:        "4a22af6ef90fe2bb1c1ed93ecce91d356846765da2063524484d37f72543804f",
         arm64_linux:  "50b19c323a439327d32d23b5b5302c646e55f9cf312ae049cfa57c55cea4363f",
         x86_64_linux: "48f66e065d0e48ea28e5f58e6d180d1b677e9ee24ed2082e10f5f38674ac8e62"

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

  conflicts_with cask: ["magpie-cli", "magpie-cli@daily"]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
