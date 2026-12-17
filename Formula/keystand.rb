class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.24"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.24/keystand-1.0.24-darwin-arm64.tar.gz"
      sha256 "0f2083395feb475129cdf0c4438714c95038798545d2185404a4808da4a32c63"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.24/keystand-1.0.24-darwin-x64.tar.gz"
      sha256 "a8bbe6e37d0265c0b67adb2b16e2b79bf14cc29237845f3c222509dc68c9250c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.24/keystand-1.0.24-linux-arm64.tar.gz"
      sha256 "89dd171b80219711195969a217341a59ac0085a39e72dc4d9038e61cb05eeb0b"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.24/keystand-1.0.24-linux-x64.tar.gz"
      sha256 "c21a593d77d4e139f8a3b3c7e36d79dee8a32550d2320a4cdf756c39de12f884"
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
