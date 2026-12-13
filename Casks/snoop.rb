cask "snoop" do
  version "0.1.0"
  sha256 "576fd9c7795e7508295d5ed58bec56d4eb52f7c590a715644a1cbe50fd383cc7"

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
