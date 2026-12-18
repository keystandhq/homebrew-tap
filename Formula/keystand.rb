class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.33"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.33/keystand-1.0.33-darwin-arm64.tar.gz"
      sha256 "8c4afaa9ca902949b9f5d85401bc7ff2423aaaf37124e4bf9a5225c4fea31162"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.33/keystand-1.0.33-darwin-x64.tar.gz"
      sha256 "6c45cd26a7cbf5f4c471febafbd57fe7cafa6bd5ca87c7015212ff99ba7d035f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.33/keystand-1.0.33-linux-arm64.tar.gz"
      sha256 "a5df38d053d53f919e369abcc4179b26c2335daa28f8815903226649de4b3703"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.33/keystand-1.0.33-linux-x64.tar.gz"
      sha256 "86a78fe3c939032dcfd72d3dbd17539e0018b66f845a2bdae7671b19b0cc1692"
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
