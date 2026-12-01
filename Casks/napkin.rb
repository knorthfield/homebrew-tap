cask "napkin" do
  version "1.3"
  sha256 "0bfeb5f166a5e550244035c730ba5cc329b930cb3d7bb573db289aa5b78741ff"

  url "https://github.com/knorthfield/napkin/releases/download/v#{version}/Napkin.zip"
  name "Napkin"
  desc "Calculator in a notepad: write calculations in numbers and words"
  homepage "https://github.com/knorthfield/napkin"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Napkin.app"

  # The notes in ~/Documents/Napkin are your files: they stay.
  zap trash: [
    "~/Library/Application Support/Napkin",
    "~/Library/Preferences/com.krisnorthfield.Napkin.plist",
  ]
end
