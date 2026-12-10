class Otelgenie < Formula
  desc "From a collector endpoint to working OpenTelemetry, guided, on your own machine"
  homepage "https://github.com/ashishbhatiya18/cli/tree/main/otelgenie"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/ashishbhatiya18/cli/releases/download/otelgenie-v0.3.1/otelgenie_darwin_arm64.tar.gz"
      sha256 "7bb619e81602eab45f4c186fc7236c28247d9a07b4062287682c9513e144f61a"
    end
    on_intel do
      url "https://github.com/ashishbhatiya18/cli/releases/download/otelgenie-v0.3.1/otelgenie_darwin_amd64.tar.gz"
      sha256 "c81ba7289f7fc9453121454ae4d5dc3e75d13b0d37b71107988bbda6b8f1d1b9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ashishbhatiya18/cli/releases/download/otelgenie-v0.3.1/otelgenie_linux_arm64.tar.gz"
      sha256 "059ff230637f3161d32903b88480ede4e3c6655e9ae0a5b1ac447d475f24cded"
    end
    on_intel do
      url "https://github.com/ashishbhatiya18/cli/releases/download/otelgenie-v0.3.1/otelgenie_linux_amd64.tar.gz"
      sha256 "c3bc183da2f6f4e5726f73ed308c38e730dc99e8bf2d7a1848c7d0535b2a4fcb"
    end
  end

  def install
    bin.install "otelgenie"
  end

  # Always the same address, so the page can be bookmarked.
  service do
    run [opt_bin/"otelgenie", "serve", "--addr", "127.0.0.1:11111"]
    keep_alive true
    log_path var/"log/otelgenie.log"
    error_log_path var/"log/otelgenie.log"
  end

  def caveats
    <<~EOS
      Say where your template is kept, fetch it, and keep the page running:
        otelgenie config template-url ADDRESS-OF-THE-TEMPLATE
        otelgenie update
        otelgenie install
      The page is then always at http://127.0.0.1:11111/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/otelgenie version")
  end
end
