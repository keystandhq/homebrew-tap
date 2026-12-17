class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.14/keystand-1.0.14-darwin-arm64.tar.gz"
      sha256 "4ca62e6b790937863863f8fc99fe2831d902e27adea24b199e6fc60e133d9f5d"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.14/keystand-1.0.14-darwin-x64.tar.gz"
      sha256 "ff23026182b88ab0af5b4ddd992e2bf18d0836ef140c33cc1f8bd2ba523b29ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.14/keystand-1.0.14-linux-arm64.tar.gz"
      sha256 "3456779c306cac63ce09039ff642e2d7c7d210388a5d4e3774ca769c293a7cb7"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.14/keystand-1.0.14-linux-x64.tar.gz"
      sha256 "81533d4fc7b6be3bd72a29e5a8e779e2069c6a67bbbbf61c089054d336f5a182"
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
