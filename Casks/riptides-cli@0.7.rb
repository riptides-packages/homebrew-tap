cask "riptides-cli@0.7" do
  version "0.7.20"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.20/riptides-cli_0.7.20_darwin_arm64.tar.gz"
    sha256 "d4d918b04ceb6130449b9f28d5f6e3df1d668710bc61f6c71a44678be5f6b249"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.20/riptides-cli_0.7.20_darwin_amd64.tar.gz"
    sha256 "6f1c0923a808fb894a46e65006706c5656463e5953c606209e3d96ac17f77d6e"
  end

  binary "riptides-cli"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/riptides-cli"]
  end
end
