class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.27"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.27/keystand-1.0.27-darwin-arm64.tar.gz"
      sha256 "ec94f4288bee99eb92299a7aa96c5128928adf7bcab3b85bf062b6dc4f2af4a0"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.27/keystand-1.0.27-darwin-x64.tar.gz"
      sha256 "a860b2b9222f86f2f26e70bbc1518b5f08d35760b4ab2d40285324443c4db8df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.27/keystand-1.0.27-linux-arm64.tar.gz"
      sha256 "db2ec3f7759b3232afc8ca2db05e9906d74fed482ba5402725ef7d74724cc756"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.27/keystand-1.0.27-linux-x64.tar.gz"
      sha256 "213009b4bd3a320f99b92620c04e748849d054881400b08ee1fa5c1f27675a10"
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
