# typed: strict

cask "font-maple-mono-normal-nfmono-cn" do
  version "7.9"
  sha256 "912e7855494f2cc6e830922364fe45ec2bc21813880234154079e00e7b4f9025"

  url "https://github.com/Lyaiya/build-aris/releases/download/maple-font/maple-mono-normal-nfmono-cn-v#{version}.zip"
  name "Maple Mono Normal NFMono CN"
  desc "Coding font with conventional forms, CJK characters and Nerd Fonts Mono icons"
  homepage "https://font.subf.dev/en/"

  livecheck do
    url "https://github.com/Lyaiya/build-aris/releases/download/maple-font/latest.json"
    strategy :json do |json|
      json.dig("maple-mono-normal-nfmono-cn", "version")&.delete_prefix("v")
    end
  end

  conflicts_with cask: "font-maple-mono-normal-nfmono-cn-unhinted"

  font "MapleMonoNormal-NFMono-CN-Bold.ttf"
  font "MapleMonoNormal-NFMono-CN-BoldItalic.ttf"
  font "MapleMonoNormal-NFMono-CN-ExtraBold.ttf"
  font "MapleMonoNormal-NFMono-CN-ExtraBoldItalic.ttf"
  font "MapleMonoNormal-NFMono-CN-ExtraLight.ttf"
  font "MapleMonoNormal-NFMono-CN-ExtraLightItalic.ttf"
  font "MapleMonoNormal-NFMono-CN-Italic.ttf"
  font "MapleMonoNormal-NFMono-CN-Light.ttf"
  font "MapleMonoNormal-NFMono-CN-LightItalic.ttf"
  font "MapleMonoNormal-NFMono-CN-Medium.ttf"
  font "MapleMonoNormal-NFMono-CN-MediumItalic.ttf"
  font "MapleMonoNormal-NFMono-CN-Regular.ttf"
  font "MapleMonoNormal-NFMono-CN-SemiBold.ttf"
  font "MapleMonoNormal-NFMono-CN-SemiBoldItalic.ttf"
  font "MapleMonoNormal-NFMono-CN-Thin.ttf"
  font "MapleMonoNormal-NFMono-CN-ThinItalic.ttf"

  zap :not_required
end
