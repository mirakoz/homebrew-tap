# mirakoz/tap

Homebrew formulae by mirakoz.

## ChargeSurf

[ChargeSurf](https://github.com/mirakoz/ChargeSurf) is a free, open-source battery charge limiter for Apple Silicon MacBooks on macOS 27.

```bash
brew install mirakoz/tap/chargesurf
chargesurf-setup
```

The formula builds ChargeSurf from source with the Xcode Command Line Tools, so macOS has no download to block. `chargesurf-setup` installs the background service (it asks for your password, as `sudo ./install.sh` does) and puts the menu bar app in `/Applications`. Run it again after `brew upgrade chargesurf`.

If Homebrew says your Command Line Tools do not support macOS 27, install the current Command Line Tools first (Software Update, or developer.apple.com/download).

The formula is built and tested on GitHub's macOS 26 runners on every change (see Actions).

To remove everything, run `chargesurf-uninstall`, then `brew uninstall chargesurf`.
