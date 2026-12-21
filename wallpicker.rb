cask "wallpicker" do
  version "0.1.0"
  sha256 "8ff7db566ec625963c9fb47d7d10e71eb271b4a29d83f04541d01d970931bb81"

  url "https://github.com/mengkorngly/wallpicker/releases/download/v#{version}/Wallpicker-#{version}.zip"
  name "Wallpicker"
  desc "Keyboard-driven wallpaper picker"
  homepage "https://github.com/mengkorngly/wallpicker"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Wallpicker.app"

  uninstall quit: "io.github.mengkorngly.wallpicker"

  zap trash: [
    "~/.config/wallpicker",
    "~/Library/Caches/wallpicker",
    "~/Library/Logs/wallpicker",
  ]
end
