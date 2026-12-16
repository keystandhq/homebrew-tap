class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.5/keystand-1.0.5-darwin-arm64.tar.gz"
      sha256 "c91cd29d3b914a81ca8d61f066d06dc07c1e45ce8cfd78824cb5d7884150f0d9"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.5/keystand-1.0.5-darwin-x64.tar.gz"
      sha256 "0ed5d527a6f31e255e4fb4b138c15e3b981a1086d4d51cd8901c69456dacf939"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.5/keystand-1.0.5-linux-arm64.tar.gz"
      sha256 "90cc3be82dddd0a62dc769e06c808b6f402968a559e528ba554eba2c4cde72ca"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.5/keystand-1.0.5-linux-x64.tar.gz"
      sha256 "6d497122b21021193bca4076bfce066f1047441b6fec54f72d4a212449dbe45f"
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
      Start it (now and at every login): keystand start
      Next:
        1. Add the extension to Chrome: open chrome://extensions, turn on Developer mode (top right),
           click Load unpacked and pick this folder: #{opt_pkgshare}/extension
        2. On the Keystand setup page that opens, click Allow automation.
        3. Pair: keystand pair <code>   (the code is on the setup page)
        4. Your first key: keystand tour
        Stuck? keystand doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keystand --version")
  end
end
