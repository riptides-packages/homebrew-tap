cask "periscopes" do
  version "0.1.0"
  sha256 "362ef8a5971353b8bbb4cb83654b2b5136f22c9888c3694c6f61fcd0cc46f015"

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
