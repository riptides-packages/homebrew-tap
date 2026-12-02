cask "riptides-cli@0.7" do
  version "0.7.16"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.16/riptides-cli_0.7.16_darwin_arm64.tar.gz"
    sha256 "5f4034776ab4e7d41e2a52aa32b5e055b4accdd493d0dc1a653ebaa45d80f7c7"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.16/riptides-cli_0.7.16_darwin_amd64.tar.gz"
    sha256 "7d87a7af697432e7bd46072951b12b0ae1795144885247abb8108ef88415a794"
  end

  binary "riptides-cli"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/riptides-cli"]
  end
end
