cask "heartbeat-pics-capture" do
  version "0.3.0"
  sha256 "6121bf94f341d79c7975efc93ad697317b657c06cf9b085a0058a12f88d6ec0b"

  url "https://cdn.heartbeat.pics/files/heartbeat-pics-capture_#{version}_aarch64.dmg"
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
