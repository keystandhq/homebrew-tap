class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.38"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.38/keystand-1.0.38-darwin-arm64.tar.gz"
      sha256 "8279425276a61eeb7ce1d8cf449414adcd0382c80ddac33d1e77811458c292d6"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.38/keystand-1.0.38-darwin-x64.tar.gz"
      sha256 "ae169d6b27c0ba23e53eeb125236c801c2d2f5614b0d362219d82b1433595da8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.38/keystand-1.0.38-linux-arm64.tar.gz"
      sha256 "b0a821158beb0b7112344c6d45f10e5ea606366a2dcc4759cf68667ca8a654cf"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.38/keystand-1.0.38-linux-x64.tar.gz"
      sha256 "244856d1391be45f303db4cc0e8ef4650d1c240fda429115831ecb5a78e6495b"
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
