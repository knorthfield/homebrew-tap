cask "quartermaster" do
  version "0.5"
  sha256 "62512ee3c5fbbf5a709c2d0bab81164136f503e9a7c87f0116bf313cc2eec67c"

  url "https://github.com/knorthfield/quartermaster/releases/download/v#{version}/Quartermaster.zip"
  name "Quartermaster"
  desc "File browser with columns, plain-English search and folder rules"
  homepage "https://github.com/knorthfield/quartermaster"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Quartermaster.app"

  # The .housekeeping.json files in your folders are your files: they stay.
  zap trash: [
    "~/Library/Application Support/Quartermaster",
    "~/Library/Preferences/com.krisnorthfield.Quartermaster.plist",
  ]
end
