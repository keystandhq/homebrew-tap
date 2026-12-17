class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.12"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.12/keystand-1.0.12-darwin-arm64.tar.gz"
      sha256 "6cf482ab5b47bebea2a62eafa61b31ed7958c1ad99116a47022857f9f1708eee"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.12/keystand-1.0.12-darwin-x64.tar.gz"
      sha256 "18e0b92d143fc030a0cd1c222da8b2cdd95cf254bb295f825c32affabf439024"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.12/keystand-1.0.12-linux-arm64.tar.gz"
      sha256 "d7d6a5c4c23daa46990b766049f4204a92681980223afa8c2dc7e5e423ee7121"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.12/keystand-1.0.12-linux-x64.tar.gz"
      sha256 "f959a3bf3ff6ac5be697db19b4924a8cd6ce7dd72c85f953121755f6daf8d79b"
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
