class HomeBackup < Formula
  desc "home background job: encrypted backups (home br) when due"
  homepage "https://github.com/ashishbhatiya18/cli/tree/main/home"
  version "0.18.0"
  license "MIT"

  on_arm do
    url "https://github.com/ashishbhatiya18/cli/releases/download/home-v0.18.0/home_darwin_arm64.tar.gz"
    sha256 "8984bdbe94f62297d1565c8acd91d5fe6065fa42c4602407f97895c31b497cdc"
  end
  on_intel do
    url "https://github.com/ashishbhatiya18/cli/releases/download/home-v0.18.0/home_darwin_amd64.tar.gz"
    sha256 "dee51ba6c69358029fabe5b61cea8d9c7b208954c0dbadfe1313315a8e823db5"
  end

  depends_on "ashishbhatiya18/tap/home"


  def install
    (libexec/"home-backup").write <<~SH
      #!/bin/sh
      exec "#{HOMEBREW_PREFIX}/bin/home" jobs run backup --if-due
    SH
    (libexec/"home-backup").chmod 0755
  end

  # Started by `home install` (or `brew services start home-backup`).
  service do
    run [opt_libexec/"home-backup"]
    run_type :interval
    interval 900
    environment_variables PATH: "#{HOMEBREW_PREFIX}/bin:#{HOMEBREW_PREFIX}/opt/libpq/bin:/usr/bin:/bin:/usr/sbin:/sbin"
    log_path var/"log/home-backup.log"
    error_log_path var/"log/home-backup.log"
  end

  test do
    assert_predicate libexec/"home-backup", :executable?
  end
end
