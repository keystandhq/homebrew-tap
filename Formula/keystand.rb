class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.37"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.37/keystand-1.0.37-darwin-arm64.tar.gz"
      sha256 "14b714b6a2da19e0f61e4b28c297020341fd6e017c5da4a3a8502baba26824e2"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.37/keystand-1.0.37-darwin-x64.tar.gz"
      sha256 "df731f858f5c288a7f8036c379b4b013ab4287ba3ab78ed45ebd1ab205670616"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.37/keystand-1.0.37-linux-arm64.tar.gz"
      sha256 "a864ded5e2dc606994070fd1c98bee210603dc3cdf67fd1cc7a6db969f50032f"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.37/keystand-1.0.37-linux-x64.tar.gz"
      sha256 "e5480470c33e32ac6e7c7f04c5a773cf0ef6f620b71f2d388851c36fe766ab5d"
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
