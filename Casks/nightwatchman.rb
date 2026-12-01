cask "nightwatchman" do
  version "1.4"
  sha256 "b1ae4eb30fbe65f03778f3b50b64b174ec3cfff55d53caadacfbca83d93acc50"

  url "https://github.com/knorthfield/nightwatchman/releases/download/v#{version}/Nightwatchman.zip"
  name "Night Watchman"
  desc "Keeps your Mac awake from the menu bar, also when the lid is closed"
  homepage "https://github.com/knorthfield/nightwatchman"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Night Watchman.app"

  zap delete: "/etc/sudoers.d/nightwatchman",
      trash:  "~/Library/Preferences/com.krisnorthfield.Nightwatchman.plist"
end
