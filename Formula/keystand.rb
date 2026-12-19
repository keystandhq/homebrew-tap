class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.44"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.44/keystand-1.0.44-darwin-arm64.tar.gz"
      sha256 "1829eeb84e463bd02147db0f61942df9b43ca9a344c833874b306446578ba80a"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.44/keystand-1.0.44-darwin-x64.tar.gz"
      sha256 "bb23cc93f6484757cca190e605589f350b53696eff03210aa2572a09497e5a6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.44/keystand-1.0.44-linux-arm64.tar.gz"
      sha256 "a298043f8c6a68d1f574feb980e45beab755cd40f812571596deee019d5dd68e"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.44/keystand-1.0.44-linux-x64.tar.gz"
      sha256 "4c7ef785047646f5cbbed61b488e49b5491ff5289adb8f15d93f78998b8494af"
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
