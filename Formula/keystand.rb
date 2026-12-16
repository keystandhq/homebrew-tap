class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.9/keystand-1.0.9-darwin-arm64.tar.gz"
      sha256 "d480df852f2aa6a192bef93ecd6175589fc650b9c442309980e8cf4a7370573a"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.9/keystand-1.0.9-darwin-x64.tar.gz"
      sha256 "461fa21faf430ee498b8a941944153a313a9c78eee4c0a8de03d158e78285777"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.9/keystand-1.0.9-linux-arm64.tar.gz"
      sha256 "bb7f3cd71d16eb73e2b198430e55aa67aa6d12116d7e559ce211ce8f5814f31b"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.9/keystand-1.0.9-linux-x64.tar.gz"
      sha256 "6c403586dc117132b7c9a250d48118a3e480a3e0e925c654af28d0c41c0b056d"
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
