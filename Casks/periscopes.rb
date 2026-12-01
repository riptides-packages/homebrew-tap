cask "periscopes" do
  version "0.0.13"
  sha256 "10c7c3670b5fa86da2017e5c98c6c77b41c5ed805d68aa34c9cfe59f97833337"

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
