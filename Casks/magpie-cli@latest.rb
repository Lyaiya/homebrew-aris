# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.8230"
  sha256 arm:          "99dba6baaed0e4d41efd0b2a102f7522eea52a12e195b57cbe65ba9b5ff148ed",
         intel:        "55e74fce1059877305eec31e51246e42f401e334a2d8627c715e5be4e627f29d",
         arm64_linux:  "f219f52f9e0b9c791122eddae051f6ac013e04c0820f79a511f0c3b1605ebe12",
         x86_64_linux: "bcf6fe5e8012544090caffffb27cf68e77ba9aeaba59dc5f5efdbcf527c3c00b"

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
