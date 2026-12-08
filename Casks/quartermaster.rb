cask "quartermaster" do
  version "0.6"
  sha256 "87bc7d8340bd7d28d6663c159066ad0064063328641b74f391b4f637a892fd90"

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
