class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.3/keystand-1.0.3-darwin-arm64.tar.gz"
      sha256 "339353420f58cb471ce5ff666205d6bb9ca910aabd2fd21b1d4f5a814f0184ca"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.3/keystand-1.0.3-darwin-x64.tar.gz"
      sha256 "1755978e660ff369cb2b0f64893a5b23c1bf89bc651abb890862175d7d0f852f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.3/keystand-1.0.3-linux-arm64.tar.gz"
      sha256 "008e97e74911971b22898c1beba27e06d80fd183431ccb05b07dd4c1683a7587"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.3/keystand-1.0.3-linux-x64.tar.gz"
      sha256 "12d6db03c12c68eb9b6884e35dff48ea957482505bcb45f468d2101663b37dc1"
    end
  end

  def install
    bin.install "keystand", "keystand-helper"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES"
    # the unpacked Chrome extension, for "Load unpacked" until the Web Store listing is live (older archives: none)
    pkgshare.install "extension" if File.exist?("extension/manifest.json")
  end

  def caveats
    <<~EOS
      Start it (now and at every login): keystand start
      Next:
        1. Add the extension to Chrome: open chrome://extensions, turn on Developer mode (top right),
           click Load unpacked and pick this folder: #{opt_pkgshare}/extension
        2. On the Keystand setup page that opens, click Allow automation.
        3. Pair: keystand pair <code>   (the code is on the setup page)
        4. Your first key: keystand tour
        Stuck? keystand doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keystand --version")
  end
end
