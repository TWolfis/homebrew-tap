cask "daily-apod" do
  version "1.2"
  sha256 "87686828289bcb4838eeb63a53f39452222e140f8cecbe1383dec198fc9bb819"

  url "https://github.com/TWolfis/Daily-APOD-macOS/releases/download/v#{version}/Daily-APOD-#{version}.zip"
  name "Daily APOD"
  desc "Shows NASA's Astronomy Picture of the Day in a window and the menu bar"
  homepage "https://github.com/TWolfis/Daily-APOD-macOS"

  depends_on macos: :tahoe

  app "Daily APOD.app"

  zap trash: "~/Library/Containers/io.wolfis.Daily-APOD"

  caveats <<~EOS
    #{token} requires macOS 26.5 or later and is not notarized by Apple.
    If macOS blocks the first launch, go to System Settings > Privacy & Security
    and click "Open Anyway".
  EOS
end
