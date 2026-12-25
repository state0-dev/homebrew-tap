cask "tileray" do
  version "0.1.3"
  sha256 "bc4ac8ea6dc9b66c2f177c252a93296d7acc9ce16db8601205d421cdb75fbb9e"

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
