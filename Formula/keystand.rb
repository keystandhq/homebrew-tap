class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.20"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.20/keystand-1.0.20-darwin-arm64.tar.gz"
      sha256 "d4ce422a143d623d97eebf8e7f23bc0eb9a3aa4f7e5821efa288c649f896ad88"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.20/keystand-1.0.20-darwin-x64.tar.gz"
      sha256 "f0b43eb5c2734e237e2cb0843ac506ab6dda4373e8fa0934efbcd485af42d34a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.20/keystand-1.0.20-linux-arm64.tar.gz"
      sha256 "ff2677471c803103891eeb0cc4dac0bd39b7ff01040aee684cd10fb8f91c9bdd"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.20/keystand-1.0.20-linux-x64.tar.gz"
      sha256 "e2dc53e398424cf9e48fe003bd6711dd10b3a3852bfa7957b02d91984ff990ea"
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
