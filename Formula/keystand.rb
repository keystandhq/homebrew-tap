class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.21"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.21/keystand-1.0.21-darwin-arm64.tar.gz"
      sha256 "ee14ef7e63410060d6d485abb3cc05a753e2f70a85ea6b82ccd8ceedba4b468a"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.21/keystand-1.0.21-darwin-x64.tar.gz"
      sha256 "76ed272da78c29ce2680e411957b6ed096268d7f4c70e95ad2ba8e6d16893555"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.21/keystand-1.0.21-linux-arm64.tar.gz"
      sha256 "233c776fedce43b16c027fe3d219323f34e25d732eecce0ab143e142c16607ec"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.21/keystand-1.0.21-linux-x64.tar.gz"
      sha256 "c6e82a793deca817c228e26ea6d0b7a5eb29c86f19d75cf736ce3984e4c316d5"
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
