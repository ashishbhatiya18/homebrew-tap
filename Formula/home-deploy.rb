class HomeDeploy < Formula
  desc "home background job: deploys new node bundles with health checks and rollback"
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
    (libexec/"home-deploy").write <<~SH
      #!/bin/sh
      exec "#{HOMEBREW_PREFIX}/bin/home" jobs run deploy --if-due
    SH
    (libexec/"home-deploy").chmod 0755
  end

  # Started by `home install` (or `brew services start home-deploy`).
  service do
    run [opt_libexec/"home-deploy"]
    run_type :interval
    interval 300
    environment_variables PATH: "#{HOMEBREW_PREFIX}/bin:#{HOMEBREW_PREFIX}/opt/libpq/bin:/usr/bin:/bin:/usr/sbin:/sbin"
    log_path var/"log/home-deploy.log"
    error_log_path var/"log/home-deploy.log"
  end

  test do
    assert_predicate libexec/"home-deploy", :executable?
  end
end
