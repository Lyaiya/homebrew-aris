# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7886"
  sha256 arm:          "6d8f53a59c828095175acc608436e48debbee6ab23626e8be951c5d2a6202bf7",
         intel:        "99ec637a76be0e1f7e62012c70c82e865828578353867193ce4cb0b0660bd95a",
         arm64_linux:  "07b9970bef2bf2d0c7591dfa438829eebe76fd1070dcdbd3b5d8de3823bdf4e6",
         x86_64_linux: "0f3f11325e56bcb473e25adb99b62d0f383dcffb3b68d4d6d9cb788c7f38fd48"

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
