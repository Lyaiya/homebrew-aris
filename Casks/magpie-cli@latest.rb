# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6569"
  sha256 arm:          "3aadf301aecb8145b3a83a9c9e48d07ec5e4474102583e7b3c3654b01e254c55",
         intel:        "5551e48975359cc631ea3c1e02bededb96ddd6b6d47f64bddb5e33a986a45d29",
         arm64_linux:  "2558eac9271be33b814d7d8929d55db60105bcfbb2f485bf2b4b3baaacbe327d",
         x86_64_linux: "76df3da278fb9829a98f7580935cad789972245baa9ed24206551bae9ea1d127"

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
