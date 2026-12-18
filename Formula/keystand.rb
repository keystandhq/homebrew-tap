class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.41"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.41/keystand-1.0.41-darwin-arm64.tar.gz"
      sha256 "44f19b1023904e272bf8c264c0793a524b43e355c929f4b70c29f2df019fba45"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.41/keystand-1.0.41-darwin-x64.tar.gz"
      sha256 "3fd3b5d909206e48c77073811805f8bcc2838cbed73ace5ac5269b165db4b212"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.41/keystand-1.0.41-linux-arm64.tar.gz"
      sha256 "3dc25aa60d3efdf2e7070dd187e6db505b106a50f1250bf674151e17377355d6"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.41/keystand-1.0.41-linux-x64.tar.gz"
      sha256 "29e9f83df9d049853e5a7dd0c7f516d6f6d47f7c48d06b313a2758468878b224"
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
