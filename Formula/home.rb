class Home < Formula
  desc "Run your homelab from your Mac: nodes, stacks, upgrades and encrypted backups"
  homepage "https://github.com/ashishbhatiya18/cli/tree/main/home"
  version "0.17.0"
  license "MIT"

  on_arm do
    url "https://github.com/ashishbhatiya18/cli/releases/download/home-v0.17.0/home_darwin_arm64.tar.gz"
    sha256 "54b5f820a179a6566afe6fcbcf4cbc754bc029882fcf7f4325cf29d41687aac0"
  end
  on_intel do
    url "https://github.com/ashishbhatiya18/cli/releases/download/home-v0.17.0/home_darwin_amd64.tar.gz"
    sha256 "e34d7e96854fb4c2adcbec0d776550c24b6277175539becfe75be15448c25a4e"
  end

  depends_on :macos
  depends_on "libpq" # pg_restore/psql/pg_dump for backup validation and restores

  def install
    bin.install "home"
  end

  def caveats
    <<~EOS
      Run `home` to set up your nodes and `home br setup` for backups, then
      `home install` to start the background jobs, one brew service each:
      home-backup, home-check, home-cleanup, home-deploy, home-videos (see `home jobs`).
      Coming from hbr? `home br` picks up your hbr settings automatically.
    EOS
  end

  test do
    assert_match "home", shell_output("#{bin}/home version")
  end
end
