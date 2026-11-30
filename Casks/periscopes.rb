cask "periscopes" do
  version "0.0.12"
  sha256 "a697656a61696777036f8653212d5e4179039d782d49c27dece3c351f071505f"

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
