class Home < Formula
  desc "Run your homelab from your Mac: nodes, stacks, upgrades and encrypted backups"
  homepage "https://github.com/ashishbhatiya18/homelab/tree/main/home-cli"
  version "0.14.1"
  license "MIT"

  on_arm do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:5fd12c4bc6d883a808bedfe3f191d109e4482ab88b6b9a0af07ba09277a53531"
    sha256 "5fd12c4bc6d883a808bedfe3f191d109e4482ab88b6b9a0af07ba09277a53531"
  end
  on_intel do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:daca4b7520046cb361699ebfe7c9274ede31b085ea83b391b0182f89dc0168d0"
    sha256 "daca4b7520046cb361699ebfe7c9274ede31b085ea83b391b0182f89dc0168d0"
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
