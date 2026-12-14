# Homebrew Tap for MacMic

This is the official Homebrew Tap for installing [MacMic](https://github.com/knowlesy/mac-mic).

## Installation

```bash
brew install --cask knowlesy/tap/macmic
```

### NeonOLED

Neon live wallpaper for OLED screens (macOS 26 or later):

```bash
brew install --cask knowlesy/tap/neonoled
```

### k-notify

Menu bar battery and mic alerts for Bluetooth mice, keyboards and headsets.
It runs inside Hammerspoon:

```bash
brew install --cask hammerspoon
brew install knowlesy/tap/k-notify
```

Then follow the steps `brew` prints to load it from `~/.hammerspoon/init.lua`.

### mini-keys

Menu-bar app (ThreeButton) and the `padctl` and `usbwatch` tools for a cheap 3-key USB macro pad (Apple silicon, macOS 14 or later):

```bash
brew install --cask knowlesy/tap/mini-keys
```

## Contributing
Please see the `CODEOWNERS` file. Contributions are welcome!
