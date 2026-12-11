cask "periscopes" do
  version "0.0.17"
  sha256 "42abf5a9affedfa1ccd7f2d89b5008e675c0e9deafae0c69df7039c527278ad9"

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
