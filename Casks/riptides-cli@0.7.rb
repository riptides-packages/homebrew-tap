cask "riptides-cli@0.7" do
  version "0.7.17"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.17/riptides-cli_0.7.17_darwin_arm64.tar.gz"
    sha256 "f6ccadec5c6c1c11a53618664f74b78034b2f27b02f881ce4d5ef759e8b2daf6"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.17/riptides-cli_0.7.17_darwin_amd64.tar.gz"
    sha256 "da1069de14e7b01abd90c27b76a372ab7711776122754592aefbe765c87a9e99"
  end

  binary "riptides-cli"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/riptides-cli"]
  end
end
