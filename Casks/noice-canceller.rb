cask "noice-canceller" do
  version "0.2.0"
  sha256 "d40cceb1e78b8f5291268d00965d305b5f294e6eaa905d3743b3e29a8ad7dc81"

  url "https://github.com/jpwhite3/noice-canceller/releases/download/v#{version}/NoiceCanceller-#{version}-arm64.pkg"
  name "NoiceCanceller"
  desc "Open-source, low-latency local AI noise cancellation for macOS"
  homepage "https://github.com/jpwhite3/noice-canceller"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  pkg "NoiceCanceller-#{version}-arm64.pkg"

  uninstall pkgutil: [
    "com.noicecanceller.app.native",
    "com.noicecanceller.mic",
  ],
            delete:  [
              "/Applications/NoiceCanceller.app",
              "/Library/Audio/Plug-Ins/HAL/NoiceCancellerMic.driver",
            ]

  zap trash: [
    "~/Library/Application Support/NoiceCanceller",
    "~/Library/LaunchAgents/com.noicecanceller.app.plist",
  ]

  caveats <<~EOS
    Preview builds are ad-hoc signed. If macOS Gatekeeper blocks installation,
    open System Settings -> Privacy & Security to allow the installer, or run:
      sudo installer -pkg "$(brew --cache)/downloads/"*NoiceCanceller* -target /

    To register Control Center widgets locally with your own Apple team ID,
    see https://github.com/jpwhite3/noice-canceller#install-macos.
  EOS
end
