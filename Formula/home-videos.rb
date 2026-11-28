class HomeVideos < Formula
  desc "home background job: daily re-encoding of Immich videos to save disk space"
  homepage "https://github.com/ashishbhatiya18/homelab/tree/main/home-cli"
  version "0.13.0"
  license "MIT"

  on_arm do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:98b1691b72e66a863da5a3e98426534682376930900447458c29df18d4f05c1a"
    sha256 "98b1691b72e66a863da5a3e98426534682376930900447458c29df18d4f05c1a"
  end
  on_intel do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:aa5f102cf26e2ee7b55efdeab92db70237ccbab17db678acb169b1747d55a0c2"
    sha256 "aa5f102cf26e2ee7b55efdeab92db70237ccbab17db678acb169b1747d55a0c2"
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
    interval 3600
    environment_variables PATH: "#{HOMEBREW_PREFIX}/bin:#{HOMEBREW_PREFIX}/opt/libpq/bin:/usr/bin:/bin:/usr/sbin:/sbin"
    log_path var/"log/home-videos.log"
    error_log_path var/"log/home-videos.log"
  end

  test do
    assert_predicate libexec/"home-videos", :executable?
  end
end
