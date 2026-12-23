class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.3/keystand-1.1.3-darwin-arm64.tar.gz"
      sha256 "58a8b086768dd34338dc4f74fb37ef45f77d5cdcb76ca7bb266f2330a022fcb1"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.3/keystand-1.1.3-darwin-x64.tar.gz"
      sha256 "4ba44a5213d7aba1b729dc7cd805618be702cbaf5ecbc4d5b5f3c718d0152b38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.3/keystand-1.1.3-linux-arm64.tar.gz"
      sha256 "6235d31f3fc96f60c708e5bab29f230f75fa315cf5c6e672c457d15db60b04d2"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.3/keystand-1.1.3-linux-x64.tar.gz"
      sha256 "8d88557ca95a9dab21d39e088f30088ba713fc1c21b28567493fe058acbd2643"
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
