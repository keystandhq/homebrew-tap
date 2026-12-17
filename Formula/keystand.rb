class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.15/keystand-1.0.15-darwin-arm64.tar.gz"
      sha256 "6704b5617cb83dab29a189fadb43819019d5c46a4893ad76f22c0a43e43f83b4"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.15/keystand-1.0.15-darwin-x64.tar.gz"
      sha256 "9d515b7423a1e8b5b6621b296e14486f279265e83594c2513d655641cb9e2964"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.15/keystand-1.0.15-linux-arm64.tar.gz"
      sha256 "05ca0ef7dbbcebef02799a9370c4688f0cdf194ee95404271eb8c57620b84a4f"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.15/keystand-1.0.15-linux-x64.tar.gz"
      sha256 "caa79a052de95ffe4bc2558b83dc84f8f55222dc1984ea983acdb5513c631c8d"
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
