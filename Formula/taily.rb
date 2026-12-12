class Taily < Formula
  desc "Use services on your tailnet (Jellyfin…) from devices on this network"
  homepage "https://github.com/ashishbhatiya18/cli/tree/main/taily"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ashishbhatiya18/cli/releases/download/taily-v0.1.1/taily_darwin_arm64.tar.gz"
      sha256 "126857c2ad26c115b9b913b33abc9d8e75454d4e075180f79ab3d82d917aec0f"
    end
    on_intel do
      url "https://github.com/ashishbhatiya18/cli/releases/download/taily-v0.1.1/taily_darwin_amd64.tar.gz"
      sha256 "ee0cb0985d03ed9aa8d515772f0a5a74154579925b88331183b9bd0d655820e1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ashishbhatiya18/cli/releases/download/taily-v0.1.1/taily_linux_arm64.tar.gz"
      sha256 "ceaecdef77f76c1d147ffe1f15094f7b66b777c3b67eb36466e0499e3f94c741"
    end
    on_intel do
      url "https://github.com/ashishbhatiya18/cli/releases/download/taily-v0.1.1/taily_linux_amd64.tar.gz"
      sha256 "709ab100d2a6f276e487bfc2ad57f4c52feeb9422457f7cba403758e7a954f15"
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
