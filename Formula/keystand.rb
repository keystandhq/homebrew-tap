class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.18/keystand-1.0.18-darwin-arm64.tar.gz"
      sha256 "506c2abeef72e3f378064f27b6fa6d95ba16584322cdc77067355f107e95ce71"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.18/keystand-1.0.18-darwin-x64.tar.gz"
      sha256 "98230dc733bfc191d89b8b124af4df52fe04e6a5ab8a3375c376ca4e604b53dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.18/keystand-1.0.18-linux-arm64.tar.gz"
      sha256 "633e08f01356603ca0c9e96361a411dc97a95150127032d8d1544da71a9f1fdd"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.18/keystand-1.0.18-linux-x64.tar.gz"
      sha256 "958d8c19338ee3d497c01e55a738f301a50f1cca6852f29b7a4f2385e10ca9eb"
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
