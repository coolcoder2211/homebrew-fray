cask "fray" do
  version "1.0.0"
  sha256 "b7ba0e98a915d1a1d0024f34d89ac602a40df2449f225d84967bca151eb2bafa"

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
