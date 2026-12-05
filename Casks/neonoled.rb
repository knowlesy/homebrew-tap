cask "neonoled" do
  version "0.2.0"
  sha256 "2c7c15996cf11bf52196a29be7dd51f53cff3a771202a5fd13716844a7c39f11"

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

    The first few minutes are slow, once: each scene is drawn live while its
    video is made in the background, then it switches to the video by itself.
    The videos take several hundred MB for the five scenes on one screen size.

    Before uninstalling, choose a different wallpaper first.

    The app is ad-hoc signed and not notarised, so macOS will ask you to
    allow it the first time (System Settings > Privacy & Security).
  EOS
end
