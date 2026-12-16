class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.6/keystand-1.0.6-darwin-arm64.tar.gz"
      sha256 "f83b1a39c95955f16b63d3a0859717676d9098b229ff1c98d0516e4d17a691cf"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.6/keystand-1.0.6-darwin-x64.tar.gz"
      sha256 "40322e992b2618e862b3a19af5cb5636fb235f6ba9100182be96f9d53a3b566e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.6/keystand-1.0.6-linux-arm64.tar.gz"
      sha256 "0ce6b03ef773decc7f060df7f11a15a9c61725e9f7ff22b33a26f4f254ed477e"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.6/keystand-1.0.6-linux-x64.tar.gz"
      sha256 "f4edd2f5899386cbf92eb48262c3603ba499a77f4888092b8f54edaf2c522bd9"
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
    playwright = <<~EOS
      With Microsoft's Playwright Extension:
        1. Add it to Chrome: https://chromewebstore.google.com/detail/playwright-extension/mmlmfjhmonkocbjadbfplnigmagldckm
        2. keystand setup
        3. keystand pair playwright   (click Copy on the page that opens)
        4. keystand get groq   (type yes when it asks)
      Or, with the Keystand extension (coming soon to the Chrome Web Store):
    EOS
    "#{playwright if OS.mac?}" + <<~EOS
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
