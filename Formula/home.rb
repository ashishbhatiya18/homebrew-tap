class Home < Formula
  desc "Run your homelab from your Mac: nodes, stacks, upgrades and encrypted backups"
  homepage "https://github.com/ashishbhatiya18/homelab/tree/main/home-cli"
  version "0.15.2"
  license "MIT"

  on_arm do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:92ce636337a3df8d6fef11cd65617205369947c9d111692230bdaabeed38d1dd"
    sha256 "92ce636337a3df8d6fef11cd65617205369947c9d111692230bdaabeed38d1dd"
  end
  on_intel do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:b46b4cfde2ebdd80d2c70e648817d8638f0e2d63d1b4fd1855765e03c7496e62"
    sha256 "b46b4cfde2ebdd80d2c70e648817d8638f0e2d63d1b4fd1855765e03c7496e62"
  end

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
