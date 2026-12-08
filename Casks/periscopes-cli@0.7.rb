cask "periscopes-cli@0.7" do
  version "0.7.20"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.20/periscopes-cli_0.7.20_darwin_arm64.tar.gz"
    sha256 "cf125b658c7b520917cb29c78a5891430bee1766598b48b857a4c129637c049d"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.20/periscopes-cli_0.7.20_darwin_amd64.tar.gz"
    sha256 "a7bb8caeec89dc2802ad0669a5a175a76d27e2986dc39493da4d31ada32e2580"
  end

  name "Periscopes CLI"
  desc "Runs a program through the Periscopes proxy and shows its AI traffic"
  homepage "https://riptides.io"

  # Built on the macOS 26 runner, which sets the binaries' minimum.
  depends_on macos: :tahoe

  binary "periscopes"
end
