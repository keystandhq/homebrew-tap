class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.8/keystand-1.0.8-darwin-arm64.tar.gz"
      sha256 "422e2b3017e2cc15136d31a5e2708dd167a8412e356b5b910c7beca8617cec0e"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.8/keystand-1.0.8-darwin-x64.tar.gz"
      sha256 "48d3b69b05696e73fddd533ef6e22abf2152e6861bed51248ebc45c3f2fab7b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.8/keystand-1.0.8-linux-arm64.tar.gz"
      sha256 "8931ba5ed95e76b900c777b29c187e8a7ed56fe956bff4c9c988e2ac3f24d27f"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.8/keystand-1.0.8-linux-x64.tar.gz"
      sha256 "d108262d4b78fb56086af7ae605591645f94b8105b7f510fcc9015a96d685035"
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
