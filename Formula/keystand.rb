class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.42"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.42/keystand-1.0.42-darwin-arm64.tar.gz"
      sha256 "69254d42fdd1d87c2866710b4405ebe0d5a72b93f4f91d3a2b2d398e33679fc8"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.42/keystand-1.0.42-darwin-x64.tar.gz"
      sha256 "45e8f38a032805f64c2872b1b7dcfaf9f91b4843ef0604480e34eab70fc43e12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.42/keystand-1.0.42-linux-arm64.tar.gz"
      sha256 "9171d968b10e2cb56738ac01eca41c76dd8fc98839c0673f3ba393e5b58e0e37"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.42/keystand-1.0.42-linux-x64.tar.gz"
      sha256 "1e2db02ad62f99221c66cd7dc1a0ae9942185564cabc3275909ca7d9e9b98734"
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
