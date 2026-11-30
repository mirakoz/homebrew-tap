# mirakoz/tap

Homebrew formulae by mirakoz.

## ChargeSurf

[ChargeSurf](https://github.com/mirakoz/ChargeSurf) is a free, open-source battery charge limiter for Apple Silicon MacBooks on macOS 27.

```bash
brew install mirakoz/tap/chargesurf
chargesurf-setup
```

The formula builds ChargeSurf from source with the Xcode Command Line Tools, so macOS has no download to block. `chargesurf-setup` installs the background service (it asks for your password, as `sudo ./install.sh` does) and puts the menu bar app in `/Applications`. Run it again after `brew upgrade chargesurf`.

To remove everything, run `chargesurf-uninstall`, then `brew uninstall chargesurf`.
