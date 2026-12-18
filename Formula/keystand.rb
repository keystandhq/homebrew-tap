class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.30"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.30/keystand-1.0.30-darwin-arm64.tar.gz"
      sha256 "982584316c8219423f7d4b06bb64b09a54e1abb942f5e3daf7e1576b722a367c"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.30/keystand-1.0.30-darwin-x64.tar.gz"
      sha256 "c44009a956ca7776f05c01ac73b8226ed787f80f00d0733fede212f741d69e2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.30/keystand-1.0.30-linux-arm64.tar.gz"
      sha256 "21ddcb671fa6a966878dc70f1577780fa8e27d7e574e090b739ff9e953a72394"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.30/keystand-1.0.30-linux-x64.tar.gz"
      sha256 "4ee38709783fb22da4c19caabdd9a691e3fdeab64a5f95985ef695aff5ce20ac"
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
