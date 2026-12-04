cask "riptides-cli@0.7" do
  version "0.7.18"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.18/riptides-cli_0.7.18_darwin_arm64.tar.gz"
    sha256 "ffd6b28250e12a087d088b18356908683e2f8843a4ef48926aaa43efc22d4e06"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.18/riptides-cli_0.7.18_darwin_amd64.tar.gz"
    sha256 "1a32d39875f8971c41335c41e4642b2ce88c380af741c8fdc869cc506e68f634"
  end

  binary "riptides-cli"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/riptides-cli"]
  end
end
