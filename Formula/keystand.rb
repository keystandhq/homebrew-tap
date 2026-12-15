class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.4/keystand-1.0.4-darwin-arm64.tar.gz"
      sha256 "ed506683161486d28b125d8f4f97c8bb292f3f2e59efda73f2aba45b4fb5d5d5"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.4/keystand-1.0.4-darwin-x64.tar.gz"
      sha256 "43f570ec6f39542d1df19180d41da87ac2e2ed297f92777da23b5b215f345390"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.4/keystand-1.0.4-linux-arm64.tar.gz"
      sha256 "35bbfb7f6353c3660de7670e596ac998d9dddc1f5ec7edc2cef3d03fca40cd57"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.4/keystand-1.0.4-linux-x64.tar.gz"
      sha256 "f244dcd7631b6e945a682b578dad53a8f2afa0de772a8dbe437523e48a6eccc7"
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
