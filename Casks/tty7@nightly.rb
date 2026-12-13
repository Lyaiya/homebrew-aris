# typed: strict

cask "tty7@nightly" do
  arch arm: "arm64", intel: "x86_64"

  version "26.10.1-nightly.202612120910"
  sha256 arm:   "8625324e2c291c7b78770bc2d26c468dc3608d8b43b9f275625b9b7616572d35",
         intel: "47ca75a7c90035c44c3dff1857bd53a44d5c2001c8461a28ba920c9ea58099d5"

  url "https://github.com/l0ng-ai/tty7/releases/download/nightly/tty7-#{version}-macos-#{arch}.dmg"
  name "tty7"
  desc "Terminal workbench with persistent sessions and remote access"
  homepage "https://tty7.io/"

  livecheck do
    url "https://github.com/l0ng-ai/tty7/releases/download/nightly/nightly.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  conflicts_with cask: "tty7"
  depends_on :macos

  app "tty7.app"
  binary "#{appdir}/tty7.app/Contents/MacOS/tty7"

  uninstall quit:   "com.github.tty7",
            script: {
              executable: "#{appdir}/tty7.app/Contents/MacOS/tty7",
              args:       ["server", "stop", "--quiet"],
            }

  zap trash: "~/Library/Preferences/com.github.tty7.plist",
      rmdir: "~/.config/tty7"

  caveats "For in-app updates, choose Nightly in Settings > General > Updates > Update channel."
end
