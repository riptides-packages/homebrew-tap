cask "periscopes" do
  version "0.0.16"
  sha256 "75f9831c1a096eaba7797339f5f1d3a0f546c227ebbec1838b17d5a4ea2e861c"

  url "https://github.com/riptides-packages/periscopes/releases/download/v#{version}/periscopes-desktop.dmg"
  name "Periscopes Desktop"
  desc "Inspects and analyzes AI traffic via the Riptides proxy"
  homepage "https://github.com/riptides-packages/periscopes"

  auto_updates true
  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "Periscopes.app"

  uninstall quit: "io.riptides.periscopes"
end
