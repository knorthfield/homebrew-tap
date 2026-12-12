cask "noop" do
  version "13.0.0"
  sha256 "532061f6ee0cc0c92338dfd23d499e2ed790224bd1329837a546b71e4ed23e57"

  url "https://github.com/knorthfield/noop/releases/download/v#{version}/NOOP.zip"
  name "NOOP"
  desc "Offline companion app for WHOOP straps"
  homepage "https://github.com/knorthfield/noop"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "NOOP.app"

  zap trash: [
    "~/Library/Application Support/NOOP",
    "~/Library/Caches/com.krisnorthfield.noop",
    "~/Library/Preferences/com.krisnorthfield.noop.plist",
  ]
end
