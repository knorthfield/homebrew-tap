cask "snoop" do
  version "0.1.1"
  sha256 "d03746fd3396a3cad0082bef639bb0d970be21b44709d59e73c43f2d6c059d7a"

  url "https://github.com/knorthfield/snoop/releases/download/v#{version}/Snoop-#{version}.zip"
  name "Snoop"
  desc "App for WHOOP bands with sleep, recovery, strain and Shortcuts actions"
  homepage "https://github.com/knorthfield/snoop"

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Snoop.app"

  zap trash: [
    "~/Library/Application Support/Snoop",
    "~/Library/Caches/com.krisnorthfield.snoop2",
    "~/Library/Preferences/com.krisnorthfield.snoop2.plist",
  ]
end
