cask "quartermaster" do
  version "0.3"
  sha256 "bb7dd24ba9ed48a35c5f9862af16bc6b668ca006dd68da6fed1e5a7dcb5299a3"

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
