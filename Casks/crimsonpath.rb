cask "crimsonpath" do
  version "0.1.2"
  sha256 "db189ff4e4fcdf61772ce143c380ba4a9872c11cb669624686c9fb9e45a2c98c"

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
