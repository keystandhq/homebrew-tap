class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.43"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.43/keystand-1.0.43-darwin-arm64.tar.gz"
      sha256 "09d65109fd1045338d3635f935b49db8d5ffa05777aa96991ba86805a98b51c6"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.43/keystand-1.0.43-darwin-x64.tar.gz"
      sha256 "05ef652cd3fdd173c9be575793ef767da5f4e49e995874fbeb969eb0a7c7a0c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.43/keystand-1.0.43-linux-arm64.tar.gz"
      sha256 "0d6fa2514f148b26c8b90bedbe3ad23060f380fcb4a1dc593556b3375a49d8fe"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.43/keystand-1.0.43-linux-x64.tar.gz"
      sha256 "ca877806e854c23a7c77baf62b7b6216d3412a883e3650d47ea4d8951392e2f0"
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
