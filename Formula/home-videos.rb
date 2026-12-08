class HomeVideos < Formula
  desc "home background job: re-encoding of Immich videos while charging, to save disk space"
  homepage "https://github.com/ashishbhatiya18/homelab/tree/main/home-cli"
  version "0.15.0"
  license "MIT"

  on_arm do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:cbec5fe228621a10335c85d0fb5e6eb24577f50f5e6776b21d529b03141db260"
    sha256 "cbec5fe228621a10335c85d0fb5e6eb24577f50f5e6776b21d529b03141db260"
  end
  on_intel do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:6a69bdeb49869ac0c151c3a4454b0d8747ca66795549e53392dc6b96390e036a"
    sha256 "6a69bdeb49869ac0c151c3a4454b0d8747ca66795549e53392dc6b96390e036a"
  end

  depends_on "ashishbhatiya18/tap/home"
  depends_on "ffmpeg"

  def install
    (libexec/"home-videos").write <<~SH
      #!/bin/sh
      exec "#{HOMEBREW_PREFIX}/bin/home" jobs run videos --if-due
    SH
    (libexec/"home-videos").chmod 0755
  end

  # Started by `home install` (or `brew services start home-videos`).
  service do
    run [opt_libexec/"home-videos"]
    run_type :interval
    interval 300
    environment_variables PATH: "#{HOMEBREW_PREFIX}/bin:#{HOMEBREW_PREFIX}/opt/libpq/bin:/usr/bin:/bin:/usr/sbin:/sbin"
    log_path var/"log/home-videos.log"
    error_log_path var/"log/home-videos.log"
  end

  test do
    assert_predicate libexec/"home-videos", :executable?
  end
end
