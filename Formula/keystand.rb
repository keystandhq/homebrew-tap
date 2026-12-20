class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.0/keystand-1.1.0-darwin-arm64.tar.gz"
      sha256 "d665f9978512a2e46406ee0f7401e885b6c78ff27afdd1bf9603b5f711dc11fa"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.0/keystand-1.1.0-darwin-x64.tar.gz"
      sha256 "d564e4ccc936c9ae7569c1f4dceda701ca0a9e9fcf52dafedb357e29fe62220b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.0/keystand-1.1.0-linux-arm64.tar.gz"
      sha256 "4ae3e140e7277342c6e6994e9540683516fa255e5a4d8ecf098d472c0103e592"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.0/keystand-1.1.0-linux-x64.tar.gz"
      sha256 "55f67a1d80bdba85b55521da052a4dcb6587f5a2aad3325112f6c38d8597475e"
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
