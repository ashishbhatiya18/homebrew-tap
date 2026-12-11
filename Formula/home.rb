class Home < Formula
  desc "Run your homelab from your Mac: nodes, stacks, upgrades and encrypted backups"
  homepage "https://github.com/ashishbhatiya18/cli/tree/main/home"
  version "0.16.0"
  license "MIT"

  on_arm do
    url "https://github.com/ashishbhatiya18/cli/releases/download/home-v0.16.0/home_darwin_arm64.tar.gz"
    sha256 "fcbcb281b3befe0deb62c96609c038846daf23803ab5854ec12278a60ef87163"
  end
  on_intel do
    url "https://github.com/ashishbhatiya18/cli/releases/download/home-v0.16.0/home_darwin_amd64.tar.gz"
    sha256 "076a9f81ec2b663e463a710628e5fc0df4a06a87e4135cc747685a0817ce5bd2"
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
