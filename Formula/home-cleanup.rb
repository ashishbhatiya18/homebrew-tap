class HomeCleanup < Formula
  desc "home background job: daily pruning of unused images and caches on every node"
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
