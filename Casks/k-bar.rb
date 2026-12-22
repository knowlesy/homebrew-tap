cask "k-bar" do
  version "0.1.0"
  sha256 "7cc45e8b0a8b94cecc8e81514dbd25f8028fcba6c088b810a0d170b9278f85cf"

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
