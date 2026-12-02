cask "periscopes-cli@0.7" do
  version "0.7.16"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.16/periscopes-cli_0.7.16_darwin_arm64.tar.gz"
    sha256 "c121c34f63544729c2f85011fc51ad2027f47dac14447b56d330725949e09605"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.16/periscopes-cli_0.7.16_darwin_amd64.tar.gz"
    sha256 "6f3e394e618c922b06b084f3d256d07da6591aaedde8feb41ffc48a12f3717c2"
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
