cask "riptides-cli@0.7" do
  version "0.7.21"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.21/riptides-cli_0.7.21_darwin_arm64.tar.gz"
    sha256 "1d96fffdc851f684d192ce89369296c910637ce6b1925bc49e6439103d15fc41"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.21/riptides-cli_0.7.21_darwin_amd64.tar.gz"
    sha256 "23ecdccf3ed8aa6268e7359f710e6b1b8cc4b69267a3cf79072c06731519d994"
  end

  binary "riptides-cli"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/riptides-cli"]
  end
end
