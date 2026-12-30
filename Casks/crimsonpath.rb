cask "crimsonpath" do
  version "0.1.0"
  sha256 "f94a07b8f008e19720cc5169c2124ebcd268a7ea1e776dc71981ef90bab34257"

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
