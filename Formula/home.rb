class Home < Formula
  desc "Run your homelab from your Mac: nodes, stacks, upgrades and encrypted backups"
  homepage "https://github.com/ashishbhatiya18/homelab/tree/main/home-cli"
  version "0.15.0"
  license "MIT"

  on_arm do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:cbec5fe228621a10335c85d0fb5e6eb24577f50f5e6776b21d529b03141db260"
    sha256 "cbec5fe228621a10335c85d0fb5e6eb24577f50f5e6776b21d529b03141db260"
  end
  on_intel do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:6a69bdeb49869ac0c151c3a4454b0d8747ca66795549e53392dc6b96390e036a"
    sha256 "6a69bdeb49869ac0c151c3a4454b0d8747ca66795549e53392dc6b96390e036a"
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
