class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.2/keystand-1.1.2-darwin-arm64.tar.gz"
      sha256 "8507f38aa53c066fe142988a53595a1d2505c92e6c65209a4551a70ce20c9c60"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.2/keystand-1.1.2-darwin-x64.tar.gz"
      sha256 "075967e133c5557e801e3d2153fc30c29f44153a180c629ea79eaed4495d6e13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.2/keystand-1.1.2-linux-arm64.tar.gz"
      sha256 "a046e2d7d97ec3807a9d89604c9ac5975ca455fa6830e0f50761c337a1f30311"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.1.2/keystand-1.1.2-linux-x64.tar.gz"
      sha256 "2c4d890024dc10b6a2cca966082b2ade033f3cd2bb3b4a7471ff42d03790fab7"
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
