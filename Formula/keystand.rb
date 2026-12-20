class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.1/keystand-1.1.1-darwin-arm64.tar.gz"
      sha256 "210a487ef08a12cf82486e8b899af3e908ff6f05e51df283bc01509224bdaedd"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.1/keystand-1.1.1-darwin-x64.tar.gz"
      sha256 "9c4b1eaf316a0ee784d5154b4770b1137b4d5882d98ff6be2c478e31c086c9df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.1/keystand-1.1.1-linux-arm64.tar.gz"
      sha256 "fa7e207c2e819e1a39c4440ab43cc653aec9e41fd4ecbc4ddb9ffdbc6acbf09e"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.1/keystand-1.1.1-linux-x64.tar.gz"
      sha256 "fcad17b46f9f19ac842c8d9d820ea411fa6a54b88cad45599467a74bd0c8b22e"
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
