class Chargesurf < Formula
  desc "Free, open-source battery charge limiter for Apple Silicon MacBooks"
  homepage "https://github.com/mirakoz/ChargeSurf"
  url "https://github.com/mirakoz/ChargeSurf/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "2f278a9bd8570f58f09d59084435be51de519f0e1744049f6b9b8f5dbee858bd"
  license "GPL-2.0-only"
  head "https://github.com/mirakoz/ChargeSurf.git", branch: "main"

  depends_on arch: :arm64
  depends_on :macos

  # Built from source with the Xcode Command Line Tools, so nothing is quarantined and
  # Gatekeeper has nothing to block. The daemon needs root, which Homebrew does not use:
  # `chargesurf-setup` installs it (asking for your password) and the menu bar app.
  def install
    system "./build.sh"
    libexec.install Dir["*"]
    (bin/"chargesurf-setup").write <<~SH
      #!/bin/bash
      # Installs or updates the ChargeSurf background service (needs your password) and
      # the menu bar app in /Applications. Run it again after `brew upgrade chargesurf`.
      set -euo pipefail
      cd "#{opt_libexec}"
      echo "Installing the ChargeSurf background service (asks for your password)..."
      sudo ./install.sh
      ./install-app.sh
    SH
    (bin/"chargesurf-uninstall").write <<~SH
      #!/bin/bash
      # Removes the background service and the menu bar app, and releases the macOS charge limit.
      set -euo pipefail
      cd "#{opt_libexec}"
      sudo ./uninstall.sh
    SH
  end

  def caveats
    <<~EOS
      To finish, run:
        chargesurf-setup
      It installs the background service (asks for your password) and puts the menu bar
      app in /Applications. Run it again after each `brew upgrade chargesurf`.

      To remove ChargeSurf completely, run chargesurf-uninstall before brew uninstall.
      ChargeSurf is experimental and needs macOS 27 or later.
    EOS
  end

  test do
    assert_predicate libexec/"build/chargesurfd", :executable?
    assert_predicate libexec/"build/ChargeSurf.app/Contents/PlugIns/ChargeSurfWidget.appex", :directory?
  end
end
