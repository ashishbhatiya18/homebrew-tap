class Home < Formula
  desc "Run your homelab from your Mac: nodes, stacks, upgrades and encrypted backups"
  homepage "https://github.com/ashishbhatiya18/cli/tree/main/home"
  version "0.19.0"
  license "MIT"

  on_arm do
    url "https://github.com/ashishbhatiya18/cli/releases/download/home-v0.19.0/home_darwin_arm64.tar.gz"
    sha256 "1df5bcdd67f3fd2fcf7f3919877a5979e9feab5117d73852b1eae4cd93d798ce"
  end
  on_intel do
    url "https://github.com/ashishbhatiya18/cli/releases/download/home-v0.19.0/home_darwin_amd64.tar.gz"
    sha256 "dd8fc709bab52e3028cc59a5cbc8b1983d619ce9cd99acb4550a3ecef52c8464"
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
