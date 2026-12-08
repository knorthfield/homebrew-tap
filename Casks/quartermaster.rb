cask "quartermaster" do
  version "0.4"
  sha256 "35a7eac7b12d5487a2b80f09c4ceab739e1ee6640dad518680a60ee35316e156"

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
