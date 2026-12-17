class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.19"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.19/keystand-1.0.19-darwin-arm64.tar.gz"
      sha256 "abbf9c709f24cee074aba60f65d83aa14b3d94f5dde3b01ba0ef22c8efe02212"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.19/keystand-1.0.19-darwin-x64.tar.gz"
      sha256 "4f997e9c8e9f090efe713106e14e93a7153691426c7a2977170d8f194d0e72ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.19/keystand-1.0.19-linux-arm64.tar.gz"
      sha256 "5b806ad7bf68bd1bac927b5202cb7b7929a3f1ab9ee1b9a760b204bfb3d70355"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.19/keystand-1.0.19-linux-x64.tar.gz"
      sha256 "095a5246e931dcbf0ecc9b77db6fb50e5decab3359faa82dce35125a412e8946"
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
