cask "mini-keys" do
  version "0.2.0"
  sha256 "a9c0d2153a85711cc9eb34e3b39cbc1703de8826a09ca0642844771a14cc33c2"

  url "https://github.com/knowlesy/homebrew-tap/releases/download/mini-keys-v#{version}/mini-keys-#{version}.zip"
  name "mini-keys"
  name "ThreeButton"
  desc "Menu-bar actions and tools for a cheap 3-key USB macro pad"
  homepage "https://github.com/knowlesy-hq/mini-keys"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "ThreeButton.app"
  binary "padctl"
  binary "usbwatch"

  uninstall quit: "local.threebutton"

  zap trash: [
    "~/Library/Application Support/ThreeButton",
    "~/Library/Preferences/local.threebutton.plist",
  ]

  caveats <<~EOS
    ThreeButton listens for F16, F17 and F18. Set the pad to send them first
    (stock firmware only, all three layers):

      for layer in 1 2 3; do padctl preset fkeys $layer; done

    Permissions:
      - Keyboard shortcut steps need Accessibility access for ThreeButton.
      - usbwatch needs Input Monitoring for your terminal. Blocking a
        keyboard interface fails as a normal user; sudo may work (untested).

    The app and tools are ad-hoc signed and not notarised, so macOS will ask
    you to allow them the first time (System Settings > Privacy & Security).
  EOS
end
