class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.29"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.29/keystand-1.0.29-darwin-arm64.tar.gz"
      sha256 "9270f33cb85376ff61975d442572fed306e2c95beeb64cfcaca65b9939a6775f"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.29/keystand-1.0.29-darwin-x64.tar.gz"
      sha256 "ad69bf17e19eaccf1c12a49394cc65a4769ded4865e97e3604e50e4ef3f49a88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.29/keystand-1.0.29-linux-arm64.tar.gz"
      sha256 "3a20c26c294fa2fecfb2ca6b1e2fa4fc0e646c4353fd164510eca6ed6ddb4925"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.29/keystand-1.0.29-linux-x64.tar.gz"
      sha256 "3963f1f6ffbe67ddcec098ffcc5f72f80741f4bf505821752541a391d36f6c6d"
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
