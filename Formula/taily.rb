class Taily < Formula
  desc "Use services on your tailnet (Jellyfin…) from devices on this network"
  homepage "https://github.com/ashishbhatiya18/cli/tree/main/taily"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ashishbhatiya18/cli/releases/download/taily-v0.1.0/taily_darwin_arm64.tar.gz"
      sha256 "5b8c3e240f8e967f54bc5a2c5c2f840be07c558292a5fe21ab63ae865d153025"
    end
    on_intel do
      url "https://github.com/ashishbhatiya18/cli/releases/download/taily-v0.1.0/taily_darwin_amd64.tar.gz"
      sha256 "0dd8a2585efc81f565c91c90b05be261b08f43624114e11da09a0b8a07a3158e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ashishbhatiya18/cli/releases/download/taily-v0.1.0/taily_linux_arm64.tar.gz"
      sha256 "04104df2a5b38d6f4704efd8b6c42698988c55a2c2fc2cabc1f8e65c256453ca"
    end
    on_intel do
      url "https://github.com/ashishbhatiya18/cli/releases/download/taily-v0.1.0/taily_linux_amd64.tar.gz"
      sha256 "4e766c05558d263e2cb9225944c3fd1ce8409574f98a5a7afc2e30a3db023ab6"
    end
  end

  def install
    bin.install "taily"
  end

  # Same paths taily install uses: $(brew --prefix)/etc and /var.
  service do
    run [opt_bin/"taily", "serve", "--config", etc/"taily/config.yaml", "--state", var/"taily"]
    keep_alive true
    log_path var/"log/taily.log"
    error_log_path var/"log/taily.log"
  end

  def caveats
    <<~EOS
      Write the config, log in to Tailscale and start the service with:
        taily install
    EOS
  end

  test do
    assert_match "taily", shell_output("#{bin}/taily version")
  end
end
