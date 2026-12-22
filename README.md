# knowlesy's Homebrew tap

Mac apps you can install with [Homebrew](https://brew.sh): MacMic, NeonOLED, k-bar, k-notify and mini-keys.

## Apps

### MacMic

10-band audio equalizer and recorder:

```bash
brew install --cask knowlesy/tap/macmic
```

<img src="docs/screenshots/macmic.png" width="240" alt="MacMic: a live equalizer with Record and Play buttons">

### NeonOLED

Neon live wallpapers for OLED screens (macOS 26 or later):

```bash
brew install --cask knowlesy/tap/neonoled
```

| Orbit Dial | Aurora Wireframe |
| --- | --- |
| <img src="docs/screenshots/neonoled-orbit-dial.jpg" width="300" alt="Orbit Dial: neon rings and marks on black"> | <img src="docs/screenshots/neonoled-aurora-wireframe.jpg" width="300" alt="Aurora Wireframe: a rippling neon grid under an aurora"> |
| **Amber Ring** | **Edge Runner** |
| <img src="docs/screenshots/neonoled-amber-ring.jpg" width="300" alt="Amber Ring: an orange ring in fine grey linework"> | <img src="docs/screenshots/neonoled-edge-runner.jpg" width="300" alt="Edge Runner: a light lapping the edge of the screen"> |
| **Beach Cats** | **Spectrum Peaks** |
| <img src="docs/screenshots/neonoled-beach-cats.jpg" width="300" alt="Beach Cats: two pixel-art cats on a towel by the sea"> | <img src="docs/screenshots/neonoled-spectrum-peaks.jpg" width="300" alt="Spectrum Peaks: rainbow bars mirrored in dark water"> |

### k-bar

Hides menu bar icons and lists them in a dropdown, with each app's own options (Apple silicon, macOS 26 or later). The app is called TopbarDrop:

```bash
brew install --cask knowlesy/tap/k-bar
```

| The dropdown | Options |
| --- | --- |
| <img src="docs/screenshots/k-bar-dropdown.png" width="240" alt="k-bar: the dropdown listing hidden menu bar apps"> | <img src="docs/screenshots/k-bar-options.png" width="300" alt="k-bar: the Options window with a tick box for each app"> |

### k-notify

Menu bar battery and mic alerts for Bluetooth mice, keyboards and headsets (Apple silicon, macOS 13 or later):

```bash
brew install --cask knowlesy/tap/k-notify
```

<img src="docs/screenshots/k-notify.png" width="600" alt="k-notify: the list of battery and microphone alerts">

Version 0.1.0 ran inside Hammerspoon. If you have it, run `brew uninstall --formula k-notify` first.

### mini-keys

Menu-bar app (ThreeButton) and the `padctl` and `usbwatch` tools for a cheap 3-key USB macro pad (Apple silicon, macOS 14 or later):

```bash
brew install --cask knowlesy/tap/mini-keys
```

<img src="docs/screenshots/mini-keys.png" width="600" alt="ThreeButton: the actions set for each of the three keys">

## Contributing
Please see the `CODEOWNERS` file. Contributions are welcome!
