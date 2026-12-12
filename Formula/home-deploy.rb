class HomeDeploy < Formula
  desc "home background job: deploys new node bundles with health checks and rollback"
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
