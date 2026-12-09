cask "periscopes-cli@0.7" do
  version "0.7.21"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.21/periscopes-cli_0.7.21_darwin_arm64.tar.gz"
    sha256 "858847ac0ed7ecd44b74ddcc07083ba56e126ba4cbf401886fc2415e12c54f5a"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.21/periscopes-cli_0.7.21_darwin_amd64.tar.gz"
    sha256 "3449851c1e46f8b57fdb8f8c90082f19b4246f4f1d17bd66e0d22c414f0be240"
  end

  name "Periscopes CLI"
  desc "Runs a program through the Periscopes proxy and shows its AI traffic"
  homepage "https://riptides.io"

  # Built on the macOS 26 runner, which sets the binaries' minimum.
  depends_on macos: :tahoe

  binary "periscopes"
end
