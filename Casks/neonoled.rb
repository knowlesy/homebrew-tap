cask "neonoled" do
  version "0.2.0"
  sha256 "a0a772c2ad37e3568dec6a9f905745467ad2477655042b818f3668f577e52f17"

  url "https://github.com/knowlesy/homebrew-tap/releases/download/neonoled-v#{version}/NeonOLED-#{version}.zip"
  name "NeonOLED"
  desc "Neon live wallpaper for OLED screens, drawn live with Metal"
  homepage "https://github.com/knowlesy/neon-oled"

  depends_on macos: ">= :tahoe"

  app "NeonOLEDWallpaperHost.app"

  uninstall quit: "com.neonoled.wallpaperhost"

  zap trash: "~/Library/Containers/com.neonoled.wallpaperhost.provider"

  caveats <<~EOS
    NeonOLED is a wallpaper provider, not a normal app.

      1. Open NeonOLEDWallpaperHost once, so macOS registers the wallpaper.
      2. Quit and reopen System Settings, go to Wallpaper, and pick a scene
         in the NeonOLED section.

    Before uninstalling, choose a different wallpaper first.

    The app is ad-hoc signed and not notarised, so macOS will ask you to
    allow it the first time (System Settings > Privacy & Security).
  EOS
end
