class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.34"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.34/keystand-1.0.34-darwin-arm64.tar.gz"
      sha256 "e4038b6b0ce889ce4af3a0172191a15cd4b645e8923e360f39e982efebe22d6b"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.34/keystand-1.0.34-darwin-x64.tar.gz"
      sha256 "07273726cd08bd04d424fc4257b132ce044b17c9d3ed9cf975f0ee20076eae9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.34/keystand-1.0.34-linux-arm64.tar.gz"
      sha256 "432399164ecf3c58d6bc28a63431970564054a5c72d93b1a659de420bc9eb6b9"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.34/keystand-1.0.34-linux-x64.tar.gz"
      sha256 "e4ca470a69495a3be7b0b9dfa33b0d650a84ebebd722a9574b15dbc780e72704"
    end
  end

  def install
    bin.install "keystand", "keystand-helper"
    bin.install "keystand-playwright" if File.exist?("keystand-playwright")
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES"
    # the unpacked Chrome extension, for "Load unpacked" until the Web Store listing is live (older archives: none)
    pkgshare.install "extension" if File.exist?("extension/manifest.json")
  end

  def caveats
    <<~EOS
      Next:
        1. Add the Playwright Extension to Chrome:
           https://keystand.dev/setup/
        2. Set up: keystand setup
        3. Connect Chrome: keystand pair playwright   (click Copy on the page that opens)
        4. Your first key: keystand tour
        Stuck? keystand doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keystand --version")
  end
end
