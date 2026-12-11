class Webtty < Formula
  desc "Browser terminal (Claude, agy and shell tabs), files and git diffs over SSH"
  homepage "https://github.com/ashishbhatiya18/cli/tree/main/webtty"
  version "0.1.0"
  license "MIT"

  on_arm do
    url "https://github.com/ashishbhatiya18/cli/releases/download/webtty-v0.1.0/webtty_linux_arm64.tar.gz"
    sha256 "96b7b542a5693b6de4327f642aeb99ec19d85672d213f1234a21ec966bafdf36"
  end
  on_intel do
    url "https://github.com/ashishbhatiya18/cli/releases/download/webtty-v0.1.0/webtty_linux_amd64.tar.gz"
    sha256 "f1939dde78e2e2e5728b63be91cc45333eb720b2bf48a518bfda5d63c5f0aed8"
  end

  depends_on :linux # no macOS builds (see scripts/build.sh)

  def install
    bin.install "webtty"
  end

  def caveats
    <<~EOS
      webtty is configured with environment variables (SSH_HOST, SSH_USER,
      SSH_KEY_FILE, SSH_HOST_FINGERPRINT, PORT…); see the README:
        https://github.com/ashishbhatiya18/cli/tree/main/webtty
    EOS
  end

  test do
    assert_predicate bin/"webtty", :executable?
  end
end
