class Home < Formula
  desc "Run your homelab from your Mac: nodes, stacks, upgrades and encrypted backups"
  homepage "https://github.com/ashishbhatiya18/homelab/tree/main/home-cli"
  version "0.13.0"
  license "MIT"

  on_arm do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:98b1691b72e66a863da5a3e98426534682376930900447458c29df18d4f05c1a"
    sha256 "98b1691b72e66a863da5a3e98426534682376930900447458c29df18d4f05c1a"
  end
  on_intel do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:aa5f102cf26e2ee7b55efdeab92db70237ccbab17db678acb169b1747d55a0c2"
    sha256 "aa5f102cf26e2ee7b55efdeab92db70237ccbab17db678acb169b1747d55a0c2"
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
