class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.17"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.17/keystand-1.0.17-darwin-arm64.tar.gz"
      sha256 "25bb74f294d7e05bc540c18a282ef11d9568e570bec8b9fd56c8ff52c1b8183a"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.17/keystand-1.0.17-darwin-x64.tar.gz"
      sha256 "e67b452ff4e9a24482d7c342c2547863a0b7e9e57710240aeadb5bfde767d669"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.17/keystand-1.0.17-linux-arm64.tar.gz"
      sha256 "47d700b2fffa0391cbcc277708601dfed93c11b19f08e95fee86ae205f21adcb"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.17/keystand-1.0.17-linux-x64.tar.gz"
      sha256 "25f77f0c1c9b06451ff4817902674f1ad9ea7a027001b5e45b2420dd8d04dfb3"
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
      The Keystand extension is coming soon to the Chrome Web Store.
    EOS
    return playwright if OS.mac?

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
