class HomeCleanup < Formula
  desc "home background job: daily pruning of unused images and caches on every node"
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
