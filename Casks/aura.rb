cask "aura" do
  version "0.11.3"
  sha256 "ac9040bdf20489bc882536df6c94b3ff76c454155352945bfcf64b6082745077"

  url "https://github.com/debugly/Aura/releases/download/Aura-macos-#{version}/Aura-macos-#{version}.zip"
  name "Aura"
  desc "Multi-platform video player based on FSPlayer"
  homepage "https://github.com/debugly/Aura"

  app "AuraPlayer.app"

  postflight do
    system_command "/usr/bin/xattr",
         args:         ["-dr", "com.apple.quarantine", "#{appdir}/AuraPlayer.app"],
         must_succeed: false
  end

  caveats <<~EOS
    安装时已尝试自动移除 macOS quarantine 隔离属性。
    如首次打开仍提示「无法打开“AuraPlayer”，因为它来自身份不明的开发者」，请在终端执行：
      sudo xattr -r -d com.apple.quarantine /Applications/AuraPlayer.app
  EOS

  zap trash: [
    "~/Library/Preferences/cn.debugly.AuraPlayer.plist",
    "~/Library/Caches/cn.debugly.AuraPlayer",
    "~/Library/Application Support/CrashReporter/AuraPlayer*",
  ]
end
