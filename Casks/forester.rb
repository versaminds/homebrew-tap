cask "forester" do
  version "1.2.0"
  sha256 "86b2d449608e0a9fdfbf3923d86222e1106752d8656b04a08161a3ec5e6bd5f3"

  url "https://github.com/versaminds/forester/releases/download/v#{version}/Forester.dmg"
  name "Forester"
  desc "LDAP and Active Directory browser"
  homepage "https://forester.versaminds.live/"

  livecheck do
    url "https://forester.versaminds.live/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Forester.app"

  zap trash: [
    "~/Library/Application Support/Forester",
    "~/Library/Caches/live.versaminds.Forester",
    "~/Library/HTTPStorages/live.versaminds.Forester",
    "~/Library/Preferences/live.versaminds.Forester.plist",
    "~/Library/Saved Application State/live.versaminds.Forester.savedState",
  ]
end
