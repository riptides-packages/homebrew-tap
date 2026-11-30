cask "riptides-cli@0.7" do
  version "0.7.14"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.14/riptides-cli_0.7.14_darwin_arm64.tar.gz"
    sha256 "b7105ba4f6bbdac9a830542a9b179ff53e25ade11fa701ea31a0245e36419237"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.14/riptides-cli_0.7.14_darwin_amd64.tar.gz"
    sha256 "c37d05c2d19b011a4a33b73033b704b2ec7323a248dd22c1ddf548ab2a55fac1"
  end

  binary "riptides-cli"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/riptides-cli"]
  end
end
