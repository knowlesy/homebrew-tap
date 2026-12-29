cask "k-bar" do
  version "0.2.0"
  sha256 "9b1043d8d44a8a6e4fdc89a847670a615c1a16b4418fcc42468b01c16f64a785"

  url "https://github.com/knowlesy/homebrew-tap/releases/download/k-bar-v#{version}/k-bar-#{version}.zip"
  name "k-bar"
  name "TopbarDrop"
  desc "Hides menu bar icons and lists them in a dropdown with each app's options"
  homepage "https://github.com/knowlesy-hq/k-bar"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "TopbarDrop.app"

  uninstall quit: "local.topbar-drop"

  zap trash: [
    "~/Library/Application Support/TopbarDrop",
    "~/Library/Preferences/local.topbar-drop.plist",
  ]

  caveats <<~EOS
    Open TopbarDrop from Applications, then allow it in System Settings >
    Privacy & Security > Accessibility. It can't list your icons without that.

    Each update needs that permission again. If TopbarDrop is already in the
    Accessibility list but doesn't work, remove it there and open it again.

    The app is ad-hoc signed and not notarised, so macOS may ask you to allow
    it the first time (System Settings > Privacy & Security).
  EOS
end
