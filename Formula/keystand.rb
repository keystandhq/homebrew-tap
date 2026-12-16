class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.7/keystand-1.0.7-darwin-arm64.tar.gz"
      sha256 "ec754cef372ab12da5171af5e2ad2d2fd0f4b1c9d37a4b44fa2ac976cabc9327"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.7/keystand-1.0.7-darwin-x64.tar.gz"
      sha256 "a954fe367f9fc289b6736cfd7e3b3d663b1249fb72ba33f44aae811c9977c5a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.7/keystand-1.0.7-linux-arm64.tar.gz"
      sha256 "92cdcaee90dfa49d5596b20451773904515c97c9c37db94bbe1b1c71e6c4326e"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.7/keystand-1.0.7-linux-x64.tar.gz"
      sha256 "818dab5abe343017058deef2def59736ec07a0ec30133f9e2219a2be5b01331d"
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
