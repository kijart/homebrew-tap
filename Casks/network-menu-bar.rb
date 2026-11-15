cask "network-menu-bar" do
  version "0.4.0"
  sha256 "83274af17da799e0fe1d22a91667d3644fb50934e9a87f5b448bc1c321505455"

  url "https://github.com/kijart/network-menu-bar/releases/download/#{version}/Network-Menu-Bar-#{version}.dmg"
  name "Network Menu Bar"
  desc "Menu bar app showing Ethernet, Wi-Fi and VPN status with their IP addresses"
  homepage "https://github.com/kijart/network-menu-bar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Network Menu Bar.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper would block the quarantined copy.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Network Menu Bar.app"]
  end

  uninstall quit: "io.github.kijart.NetworkMenuBar"

  zap trash: "~/Library/Preferences/io.github.kijart.NetworkMenuBar.plist"
end
