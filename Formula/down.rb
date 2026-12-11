class Down < Formula
  desc "Download magnet links, torrents, YouTube and URLs, then clean up the leftovers"
  homepage "https://github.com/ashishbhatiya18/cli/tree/main/down"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ashishbhatiya18/cli/releases/download/down-v0.1.2/down_darwin_arm64.tar.gz"
      sha256 "6dae966c986d39214af53a387568ff30fa198565e28bcf071525707a551c811d"
    end
    on_intel do
      url "https://github.com/ashishbhatiya18/cli/releases/download/down-v0.1.2/down_darwin_amd64.tar.gz"
      sha256 "a039f15e706a2da86639444f10e00520355af42aab291bba568ce86bd6e5a920"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ashishbhatiya18/cli/releases/download/down-v0.1.2/down_linux_arm64.tar.gz"
      sha256 "0b0adefb6a04e7712fd3510e906740e3ab7196ece4ab3da483a40b224ab010ff"
    end
    on_intel do
      url "https://github.com/ashishbhatiya18/cli/releases/download/down-v0.1.2/down_linux_amd64.tar.gz"
      sha256 "52a80b6fc3fe70fc9f9f44383465080fab80e4291437016b4220f2d922c9f37f"
    end
  end

  depends_on "aria2"    # torrents and direct downloads
  depends_on "deno"     # JS runtime yt-dlp needs for YouTube
  depends_on "ffmpeg"   # audio extraction, merging, embedding
  depends_on "sevenzip" # unpacking rar/7z, multi-part included
  depends_on "yt-dlp"

  def install
    bin.install "down"
  end

  test do
    assert_match "down", shell_output("#{bin}/down version")
  end
end
