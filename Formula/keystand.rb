class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.13"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.13/keystand-1.0.13-darwin-arm64.tar.gz"
      sha256 "f486824283764fb57760bda4ec84bc886cc1c7d33716b110befc2f4d465fad07"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.13/keystand-1.0.13-darwin-x64.tar.gz"
      sha256 "b9acd65447acedaff573508d4a9a327733290a331d3cea29d5607b4ce46d0366"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.13/keystand-1.0.13-linux-arm64.tar.gz"
      sha256 "69ac66dc4c5d69a9d1d68c0c7d0a8f0663ad17015c67b9647bbf7252d1fa4a5a"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.13/keystand-1.0.13-linux-x64.tar.gz"
      sha256 "8c18b6638f1bf5ceae7f8e8024bbd6ddfe91a4eb3fe795c3b632016659e45cf2"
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
