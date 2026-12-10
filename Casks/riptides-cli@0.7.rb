cask "riptides-cli@0.7" do
  version "0.7.22"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.22/riptides-cli_0.7.22_darwin_arm64.tar.gz"
    sha256 "98a4e5e8538af92e7b7baac9558185ad26befb64842394914d5de1c5da54299a"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.22/riptides-cli_0.7.22_darwin_amd64.tar.gz"
    sha256 "d1a640253abc9d3af618767a970221e8ca2952c7c3af5d678e44950b22ae6739"
  end

  binary "riptides-cli"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/riptides-cli"]
  end
end
