class Home < Formula
  desc "Run your homelab from your Mac: nodes, stacks, upgrades and encrypted backups"
  homepage "https://github.com/ashishbhatiya18/homelab/tree/main/home-cli"
  version "0.14.0"
  license "MIT"

  on_arm do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:55a6ad824c9539960510d6291552fe58e5db50c560a9971a06be7fd4e46f1215"
    sha256 "55a6ad824c9539960510d6291552fe58e5db50c560a9971a06be7fd4e46f1215"
  end
  on_intel do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:c172496fc1fffa8c8c1c863e0645c11f476b7cf427a75022c7f534a9237d2916"
    sha256 "c172496fc1fffa8c8c1c863e0645c11f476b7cf427a75022c7f534a9237d2916"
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
