# Heartbeat Pics for Homebrew

[Heartbeat Pics Capture](https://heartbeat.pics/download) for Mac: press a shortcut, take a screenshot, and get its link.

Needs macOS 12 or later, Apple silicon.

## Install

```bash
brew install --cask heartbeatlabs/tap/heartbeat-pics-capture
```

## First start

1. Open **Heartbeat Pics Capture**. macOS blocks it the first time.
2. Go to **System Settings → Privacy & Security** and click **Open Anyway**.
3. Allow **Screen Recording** when the app asks.
4. Connect your Heartbeat Pics account.

### Optional: skip steps 1 and 2

The app is not signed with an Apple certificate yet, so macOS blocks its first start. This command turns off Apple's first-start check for this app only. Run it before you open the app, and again after an update:

```bash
xattr -dr com.apple.quarantine "/Applications/Heartbeat Pics Capture.app"
```

## Update and remove

```bash
brew upgrade --cask heartbeat-pics-capture
brew uninstall --cask heartbeat-pics-capture         # keeps your settings
brew uninstall --zap --cask heartbeat-pics-capture   # removes them too
```

After an update, turn Screen Recording for the app off and on again in System Settings.
