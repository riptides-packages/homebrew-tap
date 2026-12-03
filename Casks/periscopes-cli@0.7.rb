cask "periscopes-cli@0.7" do
  version "0.7.17"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.17/periscopes-cli_0.7.17_darwin_arm64.tar.gz"
    sha256 "1adc0e98485559d9f36b68593a0b3d498f687ad57e3243ae17ba55940f8fbe3f"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.17/periscopes-cli_0.7.17_darwin_amd64.tar.gz"
    sha256 "3388812383c4b18d2183edd2572b519da7c570557d46de72562a5df75a15a375"
  end

  name "Periscopes CLI"
  desc "Runs a program through the Periscopes proxy and shows its AI traffic"
  homepage "https://riptides.io"

  # Built on the macOS 26 runner, which sets the binaries' minimum.
  depends_on macos: :tahoe

  binary "periscopes"
end
