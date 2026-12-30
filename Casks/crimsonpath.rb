cask "crimsonpath" do
  version "0.1.0"
  sha256 "93d96f288121e512163c121229637ac65d79410274fe911948494873ef24746b"

  url "https://github.com/scdozier/crimsonpath/releases/download/v#{version}/CrimsonPath-#{version}-macos-arm64-unsigned.dmg"
  name "CrimsonPath"
  desc "Native macOS file manager written in Blood with Downloads overview, tabs, and built-in editor"
  homepage "https://github.com/scdozier/crimsonpath"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "CrimsonPath.app"
  binary "#{appdir}/CrimsonPath.app/Contents/MacOS/CrimsonPath", target: "crimsonpath"

  zap trash: [
    "~/Library/Application Support/CrimsonPath",
    "~/Library/Caches/com.scdozier.crimsonpath",
    "~/Library/Preferences/com.scdozier.crimsonpath.plist",
  ]
end
