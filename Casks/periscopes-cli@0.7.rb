cask "periscopes-cli@0.7" do
  version "0.7.18"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.18/periscopes-cli_0.7.18_darwin_arm64.tar.gz"
    sha256 "3ff66d0d9bd7fec35e0b230bf2ee5805b7eeb0fefb2449832ad38a5bf87873b1"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.18/periscopes-cli_0.7.18_darwin_amd64.tar.gz"
    sha256 "efd66811534f7d189f1225a5a0b973c47490354ba42dcad0695da7548463e445"
  end

  name "Periscopes CLI"
  desc "Runs a program through the Periscopes proxy and shows its AI traffic"
  homepage "https://riptides.io"

  # Built on the macOS 26 runner, which sets the binaries' minimum.
  depends_on macos: :tahoe

  binary "periscopes"
end
