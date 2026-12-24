# typed: strict

cask "tty7@nightly" do
  arch arm: "arm64", intel: "x86_64"

  version "26.10.1-nightly.202612232232"
  sha256 arm:   "84acea7a8ba6c2d99181ecc91ab7e85cd2a8b477b18b6ac59695064d6bc0ddc6",
         intel: "92a8ff814f194b2439378ef909380463bdee396346797113d1497a09fa56d2c4"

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
