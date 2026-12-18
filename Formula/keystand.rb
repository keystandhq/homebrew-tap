class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.32"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.32/keystand-1.0.32-darwin-arm64.tar.gz"
      sha256 "2e1e5cb94d157cbcbf84a2bcbc8872358666356a4e9a1459a8b0d052efcc660c"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.32/keystand-1.0.32-darwin-x64.tar.gz"
      sha256 "705d7b890a5c11c402b740ff710010a28531368cc6d0c017111fd9698ce0eaa8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.32/keystand-1.0.32-linux-arm64.tar.gz"
      sha256 "b24538d681347e049085a2475559ecf8579bb1b2b8ecb91b364bf7fb695f1366"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.32/keystand-1.0.32-linux-x64.tar.gz"
      sha256 "20d64ae06a4c2066c371359d940d15085c6b5a265c453db415777098774140ac"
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
