class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.35"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.35/keystand-1.0.35-darwin-arm64.tar.gz"
      sha256 "366b47ef70792f4aae90e423701f1a24030c3fcdf0d72d4d770ac12b877eefa1"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.35/keystand-1.0.35-darwin-x64.tar.gz"
      sha256 "be8e835c76e65b6e62273ea4be31a1cceb025f989e7673055d9ca90ad3b53a2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.35/keystand-1.0.35-linux-arm64.tar.gz"
      sha256 "7df54ffbef623989dd4c9a8e387a7792837c2f53e5b9237b713b3199d7d71d00"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.35/keystand-1.0.35-linux-x64.tar.gz"
      sha256 "254f4cce08d4828811b65553eed257ee19ab70fbf3b1eb83c422484ae30263eb"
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
