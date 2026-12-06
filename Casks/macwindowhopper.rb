cask "macwindowhopper" do
  version "0.1.0"
  sha256 "ba59e5cd2965612900d1e7affdd55442b3cbbbcf9698d45f2074b1eb0a74b47a"

  url "https://github.com/jovylle/macwindowhopper/releases/download/v#{version}/MacWindowHopper-#{version}.dmg"
  name "MacWindowHopper"
  desc "Option+Tab window switcher that keeps working under Secure Event Input"
  homepage "https://github.com/jovylle/macwindowhopper"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The build is arm64 only and needs macOS 13 or newer.
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MacWindowHopper.app"

  zap trash: [
    "~/Library/Logs/MacWindowHopper",
    "~/Library/Preferences/com.jovylle.macwindowhopper.plist",
    "~/Library/Saved Application State/com.jovylle.macwindowhopper.savedState",
  ]

  caveats <<~EOS
    This build is not notarized by Apple yet, so macOS blocks the first launch.
    Open System Settings > Privacy & Security, scroll down and click "Open Anyway".

    MacWindowHopper needs the Accessibility permission to list and raise windows:
    System Settings > Privacy & Security > Accessibility, then switch on MacWindowHopper.
    Then hold Option and press Tab.
  EOS
end
