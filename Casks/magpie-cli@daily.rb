# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5225"
  sha256 arm:          "dd372f64298a96b66e6dc847cba226c6943fc57cd94b965a26744880d9e53816",
         intel:        "3eab0a9ca15c6bf9ec3d903f8feada305720cc177a9ecb6da97acf49e282877e",
         arm64_linux:  "fd9a22d581025120aa15a279dc07988c7a49918b7c92cf37b5187f031b4ad1e0",
         x86_64_linux: "16e2be91811d7143d8dd3df6342c3dd44b53c033c109cf3907bd0ed5ebbcf9ea"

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
