cask "forester" do
  version "1.2.1"
  sha256 "761128d1e14d6120178083c3b042afc779353975950733be77c8dc89748298c0"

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
