# typed: strict

cask "font-maple-mono-normal-snfm-cn" do
  version "8.1"
  sha256 "d50a1ac3038d65b5de2421e1e784c29dd81168e2ed383d47b1bc03deed9eae4c"

  url "https://github.com/Lyaiya/build-aris/releases/download/maple-font/maple-mono-normal-snfm-cn-unhinted-v#{version}.zip"
  name "Maple Mono Normal SNFM CN"
  desc "Coding font with conventional forms, CJK characters and Nerd Fonts Mono icons"
  homepage "https://font.subf.dev/en/"

  livecheck do
    url "https://github.com/Lyaiya/build-aris/releases/download/maple-font/latest.json"
    strategy :json do |json|
      json.dig("maple-mono-normal-snfm-cn-unhinted", "version")&.delete_prefix("v")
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
