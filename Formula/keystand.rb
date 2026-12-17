class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.26"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.26/keystand-1.0.26-darwin-arm64.tar.gz"
      sha256 "4d90eb1e66401b8604f79f244698abeda621146c05efca928dcab4ec74563999"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.26/keystand-1.0.26-darwin-x64.tar.gz"
      sha256 "c0ff2eff8dfd771729f3cefb9c50226e2a6c0eae4f38180c6c07932f7f0cd8c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.26/keystand-1.0.26-linux-arm64.tar.gz"
      sha256 "5ce10a038a351d12c066cd21e393574d376dd2930100434a4033903eb87928d2"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.26/keystand-1.0.26-linux-x64.tar.gz"
      sha256 "b840de3a646d71ade139d2d39b5d1f39bebfa6b4933cf39e1f2569b37b038281"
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
