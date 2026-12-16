class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.11/keystand-1.0.11-darwin-arm64.tar.gz"
      sha256 "2d4aa5e3d869b5d7053259eef7b6abe2c4db7e5ef911bdcacb3fc2a0a6dfc720"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.11/keystand-1.0.11-darwin-x64.tar.gz"
      sha256 "c4c205fbbcaeb137aa8c2ac8172e7ff17815c74e4d5c6e8b099c2880bb55253a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.11/keystand-1.0.11-linux-arm64.tar.gz"
      sha256 "3f7b0def958f220cf5b5270448c3fbdab6df9368bd6067938d23b95c766efdb1"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.11/keystand-1.0.11-linux-x64.tar.gz"
      sha256 "a0aba79bd7cc65f0f9645a295094299d36f56d048f9523010814bba47a4dc85a"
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
