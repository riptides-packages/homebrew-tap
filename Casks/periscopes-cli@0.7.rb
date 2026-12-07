cask "periscopes-cli@0.7" do
  version "0.7.19"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.19/periscopes-cli_0.7.19_darwin_arm64.tar.gz"
    sha256 "9778e1e463c1c53989de01fcad4d8605a65ba5dcf9f01a50aaba5384e4091951"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.19/periscopes-cli_0.7.19_darwin_amd64.tar.gz"
    sha256 "723e953bdc411f422390a59598a7bf0c300c601dd2c0ca43f72bd1e26242b16e"
  end

  name "Periscopes CLI"
  desc "Runs a program through the Periscopes proxy and shows its AI traffic"
  homepage "https://riptides.io"

  # Built on the macOS 26 runner, which sets the binaries' minimum.
  depends_on macos: :tahoe

  binary "periscopes"
end
