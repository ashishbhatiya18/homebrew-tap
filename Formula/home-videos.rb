class HomeVideos < Formula
  desc "home background job: re-encoding of Immich videos while charging, to save disk space"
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
