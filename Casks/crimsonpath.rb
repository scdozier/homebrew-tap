cask "crimsonpath" do
  version "0.1.0"
  sha256 "9ab1225e84d68c2da8631a035748b3f10de22c8fa42f658a06b3f4ddf72178e6"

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
