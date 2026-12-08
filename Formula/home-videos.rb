class HomeVideos < Formula
  desc "home background job: daily re-encoding of Immich videos to save disk space"
  homepage "https://github.com/ashishbhatiya18/homelab/tree/main/home-cli"
  version "0.14.1"
  license "MIT"

  on_arm do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:5fd12c4bc6d883a808bedfe3f191d109e4482ab88b6b9a0af07ba09277a53531"
    sha256 "5fd12c4bc6d883a808bedfe3f191d109e4482ab88b6b9a0af07ba09277a53531"
  end
  on_intel do
    url "https://ghcr.io/v2/ashishbhatiya18/home-cli/blobs/sha256:daca4b7520046cb361699ebfe7c9274ede31b085ea83b391b0182f89dc0168d0"
    sha256 "daca4b7520046cb361699ebfe7c9274ede31b085ea83b391b0182f89dc0168d0"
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
