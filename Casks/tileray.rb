cask "tileray" do
  version "0.1.2"
  sha256 "81088c854816d45d9674d4df3c571c99afcab19244ea5e8d052625c29116c3ba"

  url "https://tileray.app/updates/TileRay-#{version}.dmg"
  name "TileRay"
  desc "Tile windows, group tabs and switch workspaces"
  homepage "https://tileray.app/"

  livecheck do
    url "https://tileray.app/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "TileRay.app"
end
