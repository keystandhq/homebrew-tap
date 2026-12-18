class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.40"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.40/keystand-1.0.40-darwin-arm64.tar.gz"
      sha256 "d22983d54d4c5e39939e9481240b450bc5c8590720082a9a0abe92901d887168"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.40/keystand-1.0.40-darwin-x64.tar.gz"
      sha256 "9205fa3270a6ddb2af468e7fc43dc599d98e36cb599224061dda2ccc173e57f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.40/keystand-1.0.40-linux-arm64.tar.gz"
      sha256 "308bfb1249d15a3581f1ddf29a2eba48b0da54996f1e15f2f425d21ac9d99d15"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.40/keystand-1.0.40-linux-x64.tar.gz"
      sha256 "4891a4ed1bf6a55737c5b3ba8aff5ae2fef4c171e99dcafbe3cd8f504783d124"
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
