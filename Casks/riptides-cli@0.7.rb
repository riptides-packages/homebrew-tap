cask "riptides-cli@0.7" do
  version "0.7.19"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.19/riptides-cli_0.7.19_darwin_arm64.tar.gz"
    sha256 "b7f9d27bb4a20647735901002275ae4b289c6bc514f64fc95da9851d60d655c9"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.19/riptides-cli_0.7.19_darwin_amd64.tar.gz"
    sha256 "ff87afca5e0407c829d78214c580f068615056fbeb4c2de58a09e510c20923b1"
  end

  binary "riptides-cli"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/riptides-cli"]
  end
end
