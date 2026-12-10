cask "periscopes-cli@0.7" do
  version "0.7.22"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.22/periscopes-cli_0.7.22_darwin_arm64.tar.gz"
    sha256 "122fe57853b7fccb7c24079fdba5d1be5afafc880fc5e315bf9f9284d0841e28"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.22/periscopes-cli_0.7.22_darwin_amd64.tar.gz"
    sha256 "651fb4b02f02e7bad4bb2e45759d1b30d94c2c86138e1c4f5a20a0f6f8b950b5"
  end

  name "Periscopes CLI"
  desc "Runs a program through the Periscopes proxy and shows its AI traffic"
  homepage "https://riptides.io"

  # Built on the macOS 26 runner, which sets the binaries' minimum.
  depends_on macos: :tahoe

  binary "periscopes"
end
