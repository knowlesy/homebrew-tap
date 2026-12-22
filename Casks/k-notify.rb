cask "k-notify" do
  version "0.2.0"
  sha256 "fa81d62a5c2e2283f839bc0a534dfd825279bf3538a2faadde8de6b2d11d8559"

  url "https://github.com/knowlesy/homebrew-tap/releases/download/k-notify-v#{version}/k-notify-#{version}.zip"
  name "k-notify"
  desc "Menu bar battery and microphone alerts for Bluetooth devices"
  homepage "https://github.com/knowlesy-hq/k-notify"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "k-notify.app"

  uninstall quit: "com.knowlesy.k-notify"

  zap trash: "~/Library/Preferences/com.knowlesy.k-notify.plist"

  caveats <<~EOS
    Open k-notify once from Applications. It then opens at login; you can turn
    that off in its menu.

    Pausing alerts while you share your screen needs Screen & System Audio
    Recording access for k-notify (System Settings > Privacy & Security).

    The app is ad-hoc signed and not notarised, so macOS may ask you to allow
    it the first time (System Settings > Privacy & Security).
  EOS
end
