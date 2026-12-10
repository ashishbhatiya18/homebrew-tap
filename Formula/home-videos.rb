class HomeVideos < Formula
  desc "home background job: re-encoding of Immich videos while charging, to save disk space"
  homepage "https://github.com/ashishbhatiya18/homelab/tree/main/home-cli"
  version "0.15.2"
  license "MIT"

  on_arm do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:92ce636337a3df8d6fef11cd65617205369947c9d111692230bdaabeed38d1dd"
    sha256 "92ce636337a3df8d6fef11cd65617205369947c9d111692230bdaabeed38d1dd"
  end
  on_intel do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:b46b4cfde2ebdd80d2c70e648817d8638f0e2d63d1b4fd1855765e03c7496e62"
    sha256 "b46b4cfde2ebdd80d2c70e648817d8638f0e2d63d1b4fd1855765e03c7496e62"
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
