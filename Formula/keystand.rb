class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.28"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.28/keystand-1.0.28-darwin-arm64.tar.gz"
      sha256 "d4d8d0e6a724cb6fa30ab8bd70c171b9215404e9f11872cca6e25ac54bef5fd1"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.28/keystand-1.0.28-darwin-x64.tar.gz"
      sha256 "5a1d3e0292353c259234235fe5c7692807d2a481958c5b90e72afc9f2e43231c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.28/keystand-1.0.28-linux-arm64.tar.gz"
      sha256 "4e5d98d208a76543626e3322fb399cba07f2b95a944c64eae4c33d9515e9127e"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.28/keystand-1.0.28-linux-x64.tar.gz"
      sha256 "33fd761df4b94128b9789a6452d6f436ad910a8ce9b30eadda07434ea8364a45"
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
    <<~EOS
      Next:
        1. Add the Playwright Extension to Chrome:
           https://keystand.dev/setup/
        2. Set up: keystand setup
        3. Connect Chrome: keystand pair playwright   (click Copy on the page that opens)
        4. Your first key: keystand tour
        Stuck? keystand doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keystand --version")
  end
end
