class Lps < Formula
  desc "Add Content Credentials to PDFs, photos, and videos with Lens Proof Sign"
  homepage "https://github.com/lensproof/lps-cli"
  # Needed: on Linux, brew scans "64" from the arm64 and amd64 archive names.
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.3.0/lps_0.3.0_darwin_arm64.tar.gz"
      sha256 "2e6cbce56bf4bf47aed79ffa3ff379c376d112b83d92e1fa80dc37640cf341aa"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.3.0/lps_0.3.0_darwin_amd64.tar.gz"
      sha256 "3a5a0158ba530a4287a0da75641ad7ca6b0b7a95493cdcb6cba4c2c50059ed63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.3.0/lps_0.3.0_linux_arm64.tar.gz"
      sha256 "a088dc761f9b58aab3b6f625089227bd261c88d796c425217f5ff41ada913649"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.3.0/lps_0.3.0_linux_amd64.tar.gz"
      sha256 "409f37dadd01d31ce9f164bdbe05517c5a7b038a9dc5f40218ea2194d6da2466"
    end
  end

  def install
    bin.install "lps"
  end

  test do
    assert_equal "lps v#{version}", shell_output("#{bin}/lps --version").strip
    assert_match "image/jpeg", shell_output("#{bin}/lps formats")
  end
end
