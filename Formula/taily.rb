class Taily < Formula
  desc "Use services on your tailnet (Jellyfin…) from devices on this network"
  homepage "https://github.com/ashishbhatiya18/cli/tree/main/taily"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ashishbhatiya18/cli/releases/download/taily-v0.1.2/taily_darwin_arm64.tar.gz"
      sha256 "eaf1b5f010540049df59be27f9139fa676acf3e80cebbace33a806ad0055a0e5"
    end
    on_intel do
      url "https://github.com/ashishbhatiya18/cli/releases/download/taily-v0.1.2/taily_darwin_amd64.tar.gz"
      sha256 "839d7f9225c8c1a770136c9364cce9fbec0cdfa946600a9773e56b382387fb11"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ashishbhatiya18/cli/releases/download/taily-v0.1.2/taily_linux_arm64.tar.gz"
      sha256 "b9b12e7e62e3bc2fe0daf01d325cab77e36b94a5bb314ec4c6d697916af11cc2"
    end
    on_intel do
      url "https://github.com/ashishbhatiya18/cli/releases/download/taily-v0.1.2/taily_linux_amd64.tar.gz"
      sha256 "4796a9d6379752c397a96924fdcb4b1328f95959d7e046f5bf18b69189579cca"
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
