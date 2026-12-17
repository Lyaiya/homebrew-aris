# typed: strict

cask "font-maple-mono-normal-snfm-cn@beta" do
  version "8.0-beta.4"
  sha256 "9d26efc3e9a27284cf1fa1f02888251e1e98106260a87eb89e705cf9f6c2e96a"

  url "https://github.com/Lyaiya/build-aris/releases/download/maple-font/maple-mono-normal-snfm-cn-unhinted-beta-v#{version}.zip"
  name "Maple Mono Normal SNFM CN"
  desc "Coding font with conventional forms, CJK characters and Nerd Fonts Mono icons"
  homepage "https://font.subf.dev/en/"

  livecheck do
    url "https://github.com/Lyaiya/build-aris/releases/download/maple-font/latest.json"
    strategy :json do |json|
      json.dig("maple-mono-normal-snfm-cn-unhinted-beta", "version")&.delete_prefix("v")
    end
  end

  font "MapleMonoNormal-SNFM-CN-Bold.ttf"
  font "MapleMonoNormal-SNFM-CN-BoldItalic.ttf"
  font "MapleMonoNormal-SNFM-CN-ExtraBold.ttf"
  font "MapleMonoNormal-SNFM-CN-ExtraBoldItalic.ttf"
  font "MapleMonoNormal-SNFM-CN-ExtraLight.ttf"
  font "MapleMonoNormal-SNFM-CN-ExtraLightItalic.ttf"
  font "MapleMonoNormal-SNFM-CN-Italic.ttf"
  font "MapleMonoNormal-SNFM-CN-Light.ttf"
  font "MapleMonoNormal-SNFM-CN-LightItalic.ttf"
  font "MapleMonoNormal-SNFM-CN-Medium.ttf"
  font "MapleMonoNormal-SNFM-CN-MediumItalic.ttf"
  font "MapleMonoNormal-SNFM-CN-Regular.ttf"
  font "MapleMonoNormal-SNFM-CN-SemiBold.ttf"
  font "MapleMonoNormal-SNFM-CN-SemiBoldItalic.ttf"
  font "MapleMonoNormal-SNFM-CN-Thin.ttf"
  font "MapleMonoNormal-SNFM-CN-ThinItalic.ttf"

  zap :not_required
end
