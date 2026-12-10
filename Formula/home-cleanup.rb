class HomeCleanup < Formula
  desc "home background job: daily pruning of unused images and caches on every node"
  homepage "https://github.com/ashishbhatiya18/cli/tree/main/home"
  version "0.15.2"
  license "MIT"

  on_arm do
    url "https://github.com/ashishbhatiya18/cli/releases/download/home-v0.15.2/home_darwin_arm64.tar.gz"
    sha256 "3f247a4aed205b1b67fe56a9de3ae2e95b554e2b8ede8bcbed21312b4035ffe4"
  end
  on_intel do
    url "https://github.com/ashishbhatiya18/cli/releases/download/home-v0.15.2/home_darwin_amd64.tar.gz"
    sha256 "1cc9d62fde177d9f3609e53739c548d1ca6e45bda0c00b1654cc0557338f4d78"
  end

  depends_on "ashishbhatiya18/tap/home"


  def install
    (libexec/"home-cleanup").write <<~SH
      #!/bin/sh
      exec "#{HOMEBREW_PREFIX}/bin/home" jobs run cleanup --if-due
    SH
    (libexec/"home-cleanup").chmod 0755
  end

  # Started by `home install` (or `brew services start home-cleanup`).
  service do
    run [opt_libexec/"home-cleanup"]
    run_type :interval
    interval 3600
    environment_variables PATH: "#{HOMEBREW_PREFIX}/bin:#{HOMEBREW_PREFIX}/opt/libpq/bin:/usr/bin:/bin:/usr/sbin:/sbin"
    log_path var/"log/home-cleanup.log"
    error_log_path var/"log/home-cleanup.log"
  end

  test do
    assert_predicate libexec/"home-cleanup", :executable?
  end
end
