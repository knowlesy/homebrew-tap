class KNotify < Formula
  desc "Menu bar battery and mic alerts for Bluetooth devices, run by Hammerspoon"
  homepage "https://github.com/knowlesy-hq/k-notify"
  url "https://github.com/knowlesy/homebrew-tap/releases/download/k-notify-v0.1.0/k-notify.lua"
  sha256 "c31167d416396fdfbdebf508c6142dfdf0bcecf71b49ba7a552575303fac245c"
  license "MIT"

  depends_on :macos

  def install
    pkgshare.install "k-notify.lua"
  end

  def caveats
    <<~EOS
      k-notify runs inside Hammerspoon, which Homebrew installs as a cask:

        brew install --cask hammerspoon

      Then add this line to ~/.hammerspoon/init.lua and choose
      "Reload Config" from the Hammerspoon menu:

        dofile("#{opt_pkgshare}/k-notify.lua")

      Hammerspoon needs Accessibility access for the hotkeys
      (System Settings > Privacy & Security > Accessibility).
    EOS
  end

  test do
    assert_path_exists pkgshare/"k-notify.lua"
    assert_match "k-notify.alerts", (pkgshare/"k-notify.lua").read
  end
end
