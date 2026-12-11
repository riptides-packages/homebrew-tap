cask "riptides-cli@0.8" do
  version "0.8.0"

  on_arm do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.8.0/riptides-cli_0.8.0_darwin_arm64.tar.gz"
    sha256 "5f5fee2306c517c145904935d21133a11985ce66ca401f2d72400ba2f86641eb"
  end

  on_intel do
    url "https://github.com/riptides-packages/daemon/releases/download/v0.8.0/riptides-cli_0.8.0_darwin_amd64.tar.gz"
    sha256 "e12fa9ca1d1ac14e4f3d5488cbe3a304c2be79e1362f6e904b9e32538abf483c"
  end

  binary "riptides-cli"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/riptides-cli"]
  end
end
