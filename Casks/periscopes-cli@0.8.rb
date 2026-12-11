cask "periscopes-cli@0.8" do
  version "0.8.0"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.8.0/periscopes-cli_0.8.0_darwin_arm64.tar.gz"
    sha256 "7407010868c7cd3571642249f177092ecbb6ede0257f43b5e9f97cf6dbc65661"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.8.0/periscopes-cli_0.8.0_darwin_amd64.tar.gz"
    sha256 "631366d0095277778e18cfe1d9b5bb4cb4649af61449ffb7fe306a594b8abfeb"
  end

  name "Periscopes CLI"
  desc "Runs a program through the Periscopes proxy and shows its AI traffic"
  homepage "https://riptides.io"

  # Built on the macOS 26 runner, which sets the binaries' minimum.
  depends_on macos: :tahoe

  binary "periscopes"
end
