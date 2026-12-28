cask "heartbeat-pics-capture" do
  version "0.3.2"
  sha256 "0b0e8b09d19efeab2016a06757c28511b2745f10438bf6fa9326d2812e3c26c4"

  url "https://cdn.heartbeat.pics/apps/heartbeat-pics-capture_#{version}_aarch64.dmg"
  name "Heartbeat Pics Capture"
  desc "Screenshot tool that uploads to Heartbeat Pics"
  homepage "https://heartbeat.pics/download"

  livecheck do
    skip "No list of versions"
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Heartbeat Pics Capture.app"

  uninstall quit: "pics.heartbeat.capture"

  zap trash: [
    "~/.config/heartbeat-pics-capture",
    "~/Library/Caches/pics.heartbeat.capture",
    "~/Library/LaunchAgents/Heartbeat Pics Capture.plist",
    "~/Library/WebKit/pics.heartbeat.capture",
  ]

  caveats <<~EOS
    macOS blocks the first start. Open the app once, then go to
    System Settings > Privacy & Security and click "Open Anyway".
    Allow Screen Recording when the app asks.
  EOS
end
