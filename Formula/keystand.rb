class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.16/keystand-1.0.16-darwin-arm64.tar.gz"
      sha256 "39d30080a61dfa9cf65cdcb80319fbc4f8e80f3b5bdb592775223d7f33c889cd"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.16/keystand-1.0.16-darwin-x64.tar.gz"
      sha256 "3f8670f5ecc19a91aab706cfc5897db15e32459bb824ff39b0eb5104a872704c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.16/keystand-1.0.16-linux-arm64.tar.gz"
      sha256 "2b0cf2c3778b3d68964b2e22bc06d4ff2f05b34217a3189b064993ffbc73ec9c"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.16/keystand-1.0.16-linux-x64.tar.gz"
      sha256 "8b0e42e23b350eedd84ecf60be2a9fef66eeb6aa8d1a390271a37564b8c6dc50"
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
