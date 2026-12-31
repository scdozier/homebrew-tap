cask "crimsonpath" do
  version "0.1.3"
  sha256 "34ce25bea9310d84f1e1bdc9907881dceccaa668fe81d3136cec43885cf55da5"

  url "https://github.com/scdozier/crimsonpath/releases/download/v#{version}/CrimsonPath-#{version}-macos-arm64-unsigned.dmg"
  name "CrimsonPath"
  desc "Native file manager written in Blood"
  homepage "https://github.com/scdozier/crimsonpath"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "CrimsonPath.app"
  binary "#{appdir}/CrimsonPath.app/Contents/MacOS/CrimsonPath", target: "crimsonpath"

  zap trash: [
    "~/Library/Application Support/CrimsonPath",
    "~/Library/Caches/com.scdozier.crimsonpath",
    "~/Library/Preferences/com.scdozier.crimsonpath.plist",
  ]
end
