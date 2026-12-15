class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.1/keystand-1.0.1-darwin-arm64.tar.gz"
      sha256 "b110c4d2819e7695b4cad58bc2521542b371d50949c9e944b33c6d681c60d687"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.1/keystand-1.0.1-darwin-x64.tar.gz"
      sha256 "732da1156270da5ec3d66a511cbb0640056ffa2dbe6b03277420dff925343af7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.1/keystand-1.0.1-linux-arm64.tar.gz"
      sha256 "5e6911dbe38bddfc4c71d2714767804c922a383a26aa57e34b1f1ed77872050a"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.1/keystand-1.0.1-linux-x64.tar.gz"
      sha256 "19439eaa0cd3d2e83b3a2ae5c2cfc14fc070af05f5efa2a132b033b972b2ec81"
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
