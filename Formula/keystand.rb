class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.23"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.23/keystand-1.0.23-darwin-arm64.tar.gz"
      sha256 "bf3382ae8eca16cfd61feeaae82751e73bdd78067f25e82b4aac68f5e4b3bf2c"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.23/keystand-1.0.23-darwin-x64.tar.gz"
      sha256 "828bf169b42a6cffb0e3cbda346b1fc66c624cf98cbda1cff7b8f621e031e232"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.23/keystand-1.0.23-linux-arm64.tar.gz"
      sha256 "3631c608455ee73a039bada7f88cb508d0801ab1912c2778f3a4c62bc5f3de13"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.23/keystand-1.0.23-linux-x64.tar.gz"
      sha256 "1bccb798821efc67e500092f4baef19f24d6742fa73d69a76b483aab934cb33d"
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
