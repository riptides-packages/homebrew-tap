cask "riptides-cli@0.7" do
  version "0.7.15"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.15/riptides-cli_0.7.15_darwin_arm64.tar.gz"
    sha256 "fecc0e328eba3a69a686724d35f2fcf44d9393c494516d6e47b7fc519b697479"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.7.15/riptides-cli_0.7.15_darwin_amd64.tar.gz"
    sha256 "92b2ab8cf6a697f47ea70632facac9a3ee39751e06a66497aff8978a19d2990b"
  end

  binary "riptides-cli"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/riptides-cli"]
  end
end
