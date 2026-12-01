cask "periscopes-cli@0.7" do
  version "0.7.15"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.15/periscopes-cli_0.7.15_darwin_arm64.tar.gz"
    sha256 "f5319fc340c54ecd8f57a5c8404f5eb5de4a48ac54e5ff6b19dd20450b36186e"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.15/periscopes-cli_0.7.15_darwin_amd64.tar.gz"
    sha256 "77d2debaf38f53385da8950a05bd39f400041aa2a08224f31cad2dd4925b6e06"
  end

  name "Periscopes CLI"
  desc "Runs a program through the Periscopes proxy and shows its AI traffic"
  homepage "https://riptides.io"

  # Built on the macOS 26 runner, which sets the binaries' minimum.
  depends_on macos: :tahoe

  binary "periscopes"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/periscopes"]
  end
end
