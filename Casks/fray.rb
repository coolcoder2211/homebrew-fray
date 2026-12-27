cask "fray" do
  version "1.0.0"
  sha256 "9db866e0cf2771020f7f0a3dd1013a285a14ed0368c8cabe9d173da38af408eb"

  url "https://github.com/coolcoder2211/fray/releases/download/v#{version}/Fray-#{version}-arm64.dmg"
  name "Fray"
  desc "Light, fast, 100% open-source macOS browser with Homescreen Studio and Fray Shield"
  homepage "https://fraybrowser.github.io/"

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "Fray.app"

  zap trash: [
    "~/Library/Application Support/Fray",
    "~/Library/Application Support/flux",
    "~/Library/Caches/app.fray.browser",
    "~/Library/Preferences/app.fray.browser.plist",
  ]
end
