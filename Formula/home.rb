class Home < Formula
  desc "Run your homelab from your Mac: nodes, stacks, upgrades and encrypted backups"
  homepage "https://github.com/ashishbhatiya18/cli/tree/main/home"
  version "0.15.3"
  license "MIT"

  on_arm do
    url "https://github.com/ashishbhatiya18/cli/releases/download/home-v0.15.3/home_darwin_arm64.tar.gz"
    sha256 "e0534715e9d5cc21bfbd1a7590975985ab42b0c24f6eb91af38ed4e346d77dd7"
  end
  on_intel do
    url "https://github.com/ashishbhatiya18/cli/releases/download/home-v0.15.3/home_darwin_amd64.tar.gz"
    sha256 "ddb6222b1e791476e0b2f713adf9cd2138bdf44f979ad521b3d7f9c1a19709bc"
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
