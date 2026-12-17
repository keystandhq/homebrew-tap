class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.25"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.25/keystand-1.0.25-darwin-arm64.tar.gz"
      sha256 "cabfde721252bba83eb782f6d7807cc9b69a9e8017a18cb48dcd340344f8927b"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.25/keystand-1.0.25-darwin-x64.tar.gz"
      sha256 "acbdb865369e0367f447855dc02b7a5ebcc2e63f6110c614fe3b6a3cf5ab48a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.25/keystand-1.0.25-linux-arm64.tar.gz"
      sha256 "05897205b7af16d15c1abd8db869539c6bf80054516829f5722704e9b33ada6a"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.25/keystand-1.0.25-linux-x64.tar.gz"
      sha256 "ded7eed374b775234659ba753fa2c81e2ed24f5aeea63677f9bb87391564b8c8"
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
