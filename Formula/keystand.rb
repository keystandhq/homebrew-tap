class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.10/keystand-1.0.10-darwin-arm64.tar.gz"
      sha256 "a7028024a367528c09e0b5b7c9a68d19d72117bf22244e0b7bd764ef441ba2cf"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.10/keystand-1.0.10-darwin-x64.tar.gz"
      sha256 "efa0e95736515c33da4ceb63fd5102eda242c9dd590c723b5b0f0d424cd00e72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.10/keystand-1.0.10-linux-arm64.tar.gz"
      sha256 "76b660cb3aab0198a4299313fd1f1404cf512b74cb12d0694090e7b19e59446c"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.10/keystand-1.0.10-linux-x64.tar.gz"
      sha256 "492b0bca471be2450870962829ee3761fe7d65629fb6e4b35151d309e9144989"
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
