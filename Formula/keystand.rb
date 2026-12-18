class Keystand < Formula
  desc "Get API keys from your logged-in browser in one command"
  homepage "https://keystand.dev"
  version "1.0.31"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.31/keystand-1.0.31-darwin-arm64.tar.gz"
      sha256 "26a0161a9cb511d4d27b2b6ddae858ac11b49509f913cbd18037466ad2d70d75"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.31/keystand-1.0.31-darwin-x64.tar.gz"
      sha256 "78f14045f99c2a74b7bbd76bee28a6e32a25c5cb3244f493c8285d59aebf4f41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.31/keystand-1.0.31-linux-arm64.tar.gz"
      sha256 "bab0fe300a9c7b93fa1f5d3e6cf81e2aa5a33607eace3e9d0052f72f49ca5b14"
    end
    on_intel do
      url "https://github.com/keystandhq/keystand/releases/download/v1.0.31/keystand-1.0.31-linux-x64.tar.gz"
      sha256 "377f12a4e9098aa2dfe15dcbd60604d0fd9ebbb3ab065b06b4255c80984136c8"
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
