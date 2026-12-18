class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.39"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.39/keystand-1.0.39-darwin-arm64.tar.gz"
      sha256 "a59371165308cf8fa1586e1352f9b132292e6fee11767765077cfb6782ed0dbf"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.39/keystand-1.0.39-darwin-x64.tar.gz"
      sha256 "825dda7ae4bdef7088e1d49c1a3d91b797e1a203cbaf80a90e7162fadfe09242"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.39/keystand-1.0.39-linux-arm64.tar.gz"
      sha256 "c2e7bce025b0535c81b48265e75bb4632204f150138e55648515552aeb816581"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.39/keystand-1.0.39-linux-x64.tar.gz"
      sha256 "4d92d04390c7903c48dc1259370969b06190bae51d1afed146270342c7da512d"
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
