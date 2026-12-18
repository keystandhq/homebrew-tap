class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.36"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.36/keystand-1.0.36-darwin-arm64.tar.gz"
      sha256 "b25b3966f89b1b6123b8267f4fa17e227eb496200cdbb7425b04c2372de5cdf9"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.36/keystand-1.0.36-darwin-x64.tar.gz"
      sha256 "0a7c990bc275f11b2362c7ad4a47720dd13b42f15a0cbf50eae80e05d41cd660"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.36/keystand-1.0.36-linux-arm64.tar.gz"
      sha256 "2d480762f5213b466dd9bbcea570c5cf8bfbd8eb127e5d68cb06edc595028002"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.36/keystand-1.0.36-linux-x64.tar.gz"
      sha256 "f169764bb3572b18be80ae981ba0b3ec7e578832c9d0ca78dbd7058c3b89eef9"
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
