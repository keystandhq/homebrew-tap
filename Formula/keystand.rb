class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.22"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.22/keystand-1.0.22-darwin-arm64.tar.gz"
      sha256 "b05d444b5bb9fc374e75e6a022715bacaa0e970fc0ae653e2077c88cc40fa373"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.22/keystand-1.0.22-darwin-x64.tar.gz"
      sha256 "df2df217ac6402766a4785be54c7e20368cf84c6c7fe7e3f9e44f803d2ec4ac8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.22/keystand-1.0.22-linux-arm64.tar.gz"
      sha256 "dab5b9160b3aec11f3d3885f9abc2b59032a6a6b94a0493b4134d17d1dca2863"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.22/keystand-1.0.22-linux-x64.tar.gz"
      sha256 "2c7178be5e75437672fc83630c238315d7cd0db9a4ef3cb4484a8f54ee0f0a83"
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
