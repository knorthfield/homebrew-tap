cask "quartermaster" do
  version "0.1"
  sha256 "e363ff135c4e98f176aad4a10650c53ca9ca79d3de07380dcc198b02bed63136"

  url "https://github.com/knorthfield/quartermaster/releases/download/v#{version}/Quartermaster.zip"
  name "Quartermaster"
  desc "Library-style file manager with plain-English search and folder rules"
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
