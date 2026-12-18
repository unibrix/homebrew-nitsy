cask "nitsy" do
  version "0.1.1"
  sha256 "eae97599177397b469b8d95b401e4a736302d558644af15a3bf3a8924450e4b6"

  url "https://github.com/unibrix/nitsy/releases/download/v#{version}/Nitsy.dmg",
      verified: "github.com/unibrix/nitsy/"
  name "Nitsy"
  desc "Brightness keys and slider for external monitors over DDC/CI"
  homepage "https://nitsy.app/"

  livecheck do
    url "https://nitsy.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Nitsy.app"

  uninstall quit: "app.nitsy.Nitsy"

  zap trash: [
    "~/Library/Application Support/Nitsy",
    "~/Library/Caches/app.nitsy.Nitsy",
    "~/Library/HTTPStorages/app.nitsy.Nitsy",
    "~/Library/Preferences/app.nitsy.Nitsy.plist",
  ]
end
